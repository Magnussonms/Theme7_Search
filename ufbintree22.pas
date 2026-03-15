unit ufbintree22;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls;

type
  Tfbintree22 = class(TForm)
    ListBox1: TListBox;
    Button1: TButton;
    Button2: TButton;
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fbintree22: Tfbintree22;

implementation
uses utreetools, utypes;

{$R *.dfm}

type

  tintpair = array[ 1..2 ] of integer;

//---------------------------------------------------------
(*Wed, 18 Jun 1902 08:00:00 GMT
//Re:Binary Tree

//Quote
//> im in the same boat :o)
//> > Does anyone know where I can get some simple code to create a binary tree
//> > structure in PASCAL? Thanks in advance.

//   This may help both of you:
//program BINARY_TREE;  //    { Binary Tree with Pointers Example }

const EOD = -98765;                       { End-of-Data value }

type BTT  = ^NODE;                      { define pointer type }
     NODE = record                   { template for tree node }
       NUM    : integer;                         { node value }
       LP, RP : BTT                                { pointers }
     end;

type BTT2  = ^NODE2;                      { define pointer type }
     NODE2 = record                   { template for tree node }
       intpair  : tintpair;                         { node value }
       LP, RP : BTT2                                { pointers }
     end;

var  CURR : integer;                    { current input value }
     TREE : BTT;                           { pointer variable }
     MORE : boolean;
                         { input data control }
var  currpair : tintpair;                    { current input value }
     Intpairtree : BTT2;                           { pointer variable }
 //    MORE : boolean;
     found : boolean;
*)

procedure ListboxPRINTTREE(FILLED : BTT);         { print tree data }
begin
  if FILLED <> nil then                   { process some data }
    begin
      ListboxPRINTTREE (FILLED^.LP);          { process left node(s) }
      fbintree22.ListBox1.items.add( inttostr( FILLED^.NUM ));   { write out current node value }
      ListboxPRINTTREE (FILLED^.RP)          { process right node(s) }
    end
end;

function buildinttree: boolean;
var i :integer;
begin
result := false;
try

 tree := nil;

 for i := 0 to 50 do
 begin
    curr := random( 50 );
    insert( tree );
 end;

 fbintree22.listbox1.clear;
 ListboxPRINTTREE( tree );

except
 exit
end;
result := true;
end;

procedure ListboxPRINTIntpairs(FILLED : BTT2);         { print tree data }
begin
  if FILLED <> nil then                   { process some data }
    begin
      ListboxPRINTIntpairs (FILLED^.LP);          { process left node(s) }
      fbintree22.ListBox1.items.add( inttostr( FILLED^.intpair[1] ) + ', ' + inttostr( FILLED^.intpair[2]));   { write out current node value }
      ListboxPRINTIntpairs (FILLED^.RP)          { process right node(s) }
    end
end;

function buildIntPairtree: boolean;
var i :integer;
begin
result := false;
try

 Intpairtree := nil;

 fbintree22.listbox1.clear;

 for i := 0 to 50 do
 begin
    currpair[1] := random( 50 );
    currpair[2] := random( 50 );

    insertintpair( Intpairtree );

    found := false;
    if not FindIntPair( Intpairtree ) then
       showmessage('error: pair not found');

 end;

 ListboxPRINTIntpairs( Intpairtree );

except
 exit
end;
result:= true
end;


procedure Tfbintree22.Button1Click(Sender: TObject);
begin
  if not buildinttree then
   showmessage( 'buildtree failed');
end;

procedure Tfbintree22.Button2Click(Sender: TObject);
begin
    if not buildIntPairtree then
   showmessage( 'buildIntPairtree failed');
end;

procedure Tfbintree22.FormCreate(Sender: TObject);
begin
randomize;
end;

end.

