# Theme7 Architecture Flowchart

This diagram summarizes the runtime structure of Theme7 based on startup wiring in the project file and major units.

```mermaid
flowchart TD
    A[Theme7 Startup<br/>Theme7.dpr] --> B[Application.Initialize]
    B --> C[Create Main UI<br/>TMainForm]
    B --> D[Create Data Module<br/>Tdm in udatamodule]
    B --> E[Create Supporting Forms/Frames]
    C --> F[Application.Run Event Loop]

    subgraph UI[Presentation Layer]
      C --> UI1[Menus, Toolbars, Buttons]
      C --> UI2[DBGrids + StringGrids]
      C --> UI3[Charts + Diagram Frames]
      C --> UI4[Feature Frames<br/>frstatechart, frnetwork, frsql, etc.]
    end

    subgraph APP[Application/Domain Layer]
      G[Search + Pattern Logic<br/>usearch, usearchproc, upattools, ucliques]
      H[Statistics + Analysis<br/>ucistats, ubinomcalc, udistri, udynstats]
      I[Transformation + Selection<br/>udatatrans, uselectiontools, utabletools]
      J[Visualization Services<br/>ucharttools, udiagramtools, udrawconnchart]
    end

    subgraph DATA[Data Access Layer]
      D --> D1[FireDAC Connection]
      D1 --> D2[SQLite Database<br/>theme7.sqlite]
      D --> D3[FDTable/FDDataSource Sets<br/>Base, RawData, EventType, Path, etc.]
      D3 --> UI2
    end

    subgraph IO[Import/Export + Files]
      K[Data I/O Units<br/>udataiotools, uimport, uexport, uexcelread]
      L[Project/File Utilities<br/>udirectorytools, ufiletools, uio24]
      M[Logs<br/>startup.log, error.log]
    end

    UI1 --> G
    UI1 --> H
    UI1 --> I
    G --> D3
    H --> D3
    I --> D3
    D3 --> J
    J --> UI3

    K --> D3
    L --> K
    A --> M
    D --> M

    N[External Input Files<br/>Raw data, VVT, CSV-like sources] --> K
    K --> O[Derived Tables + Views]
    O --> D3
```

## Read Guide

- Startup is centralized in the project file, which creates the main form and data module before entering the event loop.
- The main form acts as the interaction hub, while feature units perform search/statistics/selection logic.
- The data module is the data gateway: FireDAC + SQLite + table/datasource orchestration.
- Import/export units bridge external files and internal working tables.

---

# Theme7 Data Flow Diagram

```mermaid
flowchart LR
    subgraph EXT[External Sources]
        F1[Raw data files<br/>.txt / .csv]
        F2[VVT files<br/>.vvt]
        F3[Excel / grid files<br/>.xlsx]
        F4[SQLite DB<br/>theme7.sqlite]
    end

    subgraph IMP[Import Layer]
        I1[uimport / uio24<br/>Raw data parser]
        I2[uvvttools / uvvtopening<br/>VVT loader]
        I3[uexcelread<br/>Excel reader]
        I4[FireDAC / FDConnection1<br/>udatamodule]
    end

    subgraph DM[Data Module - Tdm<br/>udatamodule.pas]
        T1[RawDataTable]
        T2[BaseTable<br/>pattern stats]
        T3[EventTypeTable]
        T4[PathTable]
        T5[PacketTable / BurstTable]
        T6[IndepVarsTable]
        T7[DoubleSeriesTable]
        T8[WorkTable / ProcessingTable]
        T9[MHSTable / ParamEstTable]
        T10[KTable / SelectionTables]
    end

    subgraph DOM[Domain Processing]
        P1[Search Engine<br/>usearch, usearchproc]
        P2[Pattern Tools<br/>upattools, udynpattools]
        P3[Stats Engine<br/>ucistats, ubinomcalc, udynstats]
        P4[Interval / Burst<br/>uburstdetector, uintervals]
        P5[CI / Permutation<br/>ucitools, ubintest2011]
    end

    subgraph UI[Main Form Outputs]
        G1[DBGrid - Pattern stats]
        G2[DBGrid - Event types]
        G3[DBGrid - Paths]
        G4[StringGrid / TStringGrid]
        G5[TChart / Visualization]
        G6[Status + Progress]
    end

    subgraph EXP[Export Layer]
        E1[uexport<br/>Table/text export]
        E2[udataiotools<br/>CSV / structured]
        E3[uvvt2table<br/>VVT translation]
    end

    F1 --> I1
    F2 --> I2
    F3 --> I3
    F4 --> I4

    I1 --> T1
    I2 --> T3
    I3 --> T8
    I4 --> T1
    I4 --> T2
    I4 --> T3

    T1 --> P1
    T2 --> P2
    T2 --> P3
    T3 --> P4
    T3 --> P5
    T4 --> P2
    T5 --> P4
    T6 --> P3

    P1 --> T2
    P1 --> T4
    P2 --> T8
    P3 --> T9
    P4 --> T5
    P5 --> T2

    T2 --> G1
    T3 --> G2
    T4 --> G3
    T7 --> G5
    T8 --> G4
    T10 --> G1
    P3 --> G5

    T1 --> E1
    T2 --> E1
    T2 --> E2
    T3 --> E3
```

## Data Flow Read Guide

- External files enter through typed import units (raw, VVT, Excel) and land in specific `FDTable` slots in `Tdm`.
- Domain processing units read from tables, compute results, and write back to working/output tables.
- The main form binds `TDataSource` components to DBGrids and charts for live display.
- Export units read from `BaseTable` / `RawDataTable` and write to files.
