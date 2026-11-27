unit cal2;

{$mode ObjFPC}{$H+}


interface


uses
  Classes, SysUtils, Forms, Controls, Graphics, Dialogs, StdCtrls;

type

  { TForm2 }

  TForm2 = class(TForm)
    Button1: TButton;
    Button10: TButton;
    Button11: TButton;
    Button12: TButton;
    Button13: TButton;
    Button14: TButton;
    Button15: TButton;
    Button16: TButton;
    Button17: TButton;
    Button18: TButton;
    Button19: TButton;
    Button2: TButton;
    Button20: TButton;
    Button21: TButton;
    Button22: TButton;
    Button23: TButton;
    Button24: TButton;
    Button25: TButton;
    Button26: TButton;
    Button27: TButton;
    Button28: TButton;
    Button29: TButton;
    Button3: TButton;
    Button30: TButton;
    Button31: TButton;
    Button32: TButton;
    Button33: TButton;
    Button34: TButton;
    Button35: TButton;
    Button36: TButton;
    Button37: TButton;
    Button38: TButton;
    Button39: TButton;
    Button4: TButton;
    Button5: TButton;
    Button6: TButton;
    Button7: TButton;
    Button8: TButton;
    Button9: TButton;
    CheckBox1: TCheckBox;
    Edit1: TEdit;
    RadioButton1: TRadioButton;
    RadioButton2: TRadioButton;
    procedure Button10Click(Sender: TObject);
    procedure Button11Click(Sender: TObject);
    procedure Button12Click(Sender: TObject);
    procedure Button13Click(Sender: TObject);
    procedure Button14Click(Sender: TObject);
    procedure Button15Click(Sender: TObject);
    procedure Button16Click(Sender: TObject);
    procedure Button17Click(Sender: TObject);
    procedure Button18Click(Sender: TObject);
    procedure Button19Click(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure Button20Click(Sender: TObject);
    procedure Button21Click(Sender: TObject);
    procedure Button22Click(Sender: TObject);
    procedure Button23Click(Sender: TObject);
    procedure Button24Click(Sender: TObject);
    procedure Button25Click(Sender: TObject);
    procedure Button26Click(Sender: TObject);
    procedure Button27Click(Sender: TObject);
    procedure Button28Click(Sender: TObject);
    procedure Button29Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure Button30Click(Sender: TObject);
    procedure Button31Click(Sender: TObject);
    procedure Button32Click(Sender: TObject);
    procedure Button33Click(Sender: TObject);
    procedure Button34Click(Sender: TObject);
    procedure Button35Click(Sender: TObject);
    procedure Button36Click(Sender: TObject);
    procedure Button37Click(Sender: TObject);
    procedure Button38Click(Sender: TObject);
    procedure Button39Click(Sender: TObject);
    procedure Button3Click(Sender: TObject);
    procedure Button4Click(Sender: TObject);
    procedure Button5Click(Sender: TObject);
    procedure Button6Click(Sender: TObject);
    procedure Button7Click(Sender: TObject);
    procedure Button8Click(Sender: TObject);
    procedure Button9Click(Sender: TObject);
    procedure CheckBox1Change(Sender: TObject);
    procedure Edit1Change(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure RadioButton1Change(Sender: TObject);
    procedure RadioButton2Change(Sender: TObject);
  private

  public

  end;

var
  Form2: TForm2;
       c: char;
       t: double;
    type
  TSinais = record
    items: array[1..99] of Char;
    top: Integer;
  end;
  type
  Stack = record
    items: array[1..99] of Double;
    top: Integer;
  end;
        sinais = Tsinais;



implementation
function IsOperator(C: Char): Boolean;
begin
  Result := C in ['+', '-', '*', '/',' ','^','~','V','l','n','t','s','c','r','S','C','T'];
end;
procedure AdicionarS(var s: Stack; c: Double);
begin
  if s.top = 99 then
    WriteLn('Erro: Estouro de pilha')
  else
  begin
    s.top := s.top + 1;
    s.items[s.top] := c;
  end;
end;
function RemoverS(var s: Stack): Double;
begin
  t := s.items[s.top];
  s.top := s.top - 1;
  result := t;
end;

procedure Adicionar(var s: TSinais; c: Char);
begin
  if s.top = 99 then
    WriteLn('Erro: Estouro de pilha')
  else
  begin
    s.top := s.top + 1;
    s.items[s.top] := c;
  end;
end;

function Remover(var s: TSinais): Char;
begin
  c := s.items[s.top];
  s.top := s.top - 1;
  result := c;
end;

 function Importa(op: Char): Integer;
begin
  case op of
    '+', '-': Result := 1;
    '*', '/': Result := 2;
    's','c','t','T','C','S' : Result :=3;
    '^','r','V','l','n': Result:= 4   ;
     '!' : Result :=5;
    '~' : Result :=6;
  else
    Result := 0;
  end;
end;

 procedure Empolonesa(eq: String; var polo: String);
var
  pilha: TSinais;
  i: Integer;
  carac: Char;
begin
  pilha.top := 0;
  polo := ''; // Inicializa a string

  for i := 1 to Length(eq) do
  begin
    carac := eq[i];

    if( (  (carac >= '0') and (carac <= '9') ) or (carac='e')or (carac='P')or(carac=',') )then
    begin
      polo := polo + carac;
    end
    else if carac = '(' then
    begin
      Adicionar(pilha, carac);
    end
    else if carac = ')' then
    begin
      while (pilha.top <> 0) and (pilha.items[pilha.top] <> '(') do
      begin
        polo := polo + Remover(pilha);
      end;
      if pilha.top <> 0 then
        Remover(pilha); // Remove '('
    end
    else
    begin
      while (pilha.top <> 0) and (Importa(pilha.items[pilha.top]) >= Importa(carac)) do
      begin
        polo := polo + Remover(pilha);
      end;
      polo := polo + ' ';
      Adicionar(pilha, carac);
    end;
  end;

  while pilha.top <> 0 do
  begin
    polo := polo + Remover(pilha);
  end;
end;




{$R *.lfm}

{ TForm2 }

procedure TForm2.RadioButton2Change(Sender: TObject);
begin
  {$ASMMODE intel }
        asm

        end;
end;

procedure TForm2.Button37Click(Sender: TObject);
begin
   Edit1.Text:='';
end;

procedure TForm2.Button38Click(Sender: TObject);
begin
  Edit1.Text:=Edit1.Text +')';
end;

procedure TForm2.Button39Click(Sender: TObject);
begin
  Edit1.Text:=Edit1.Text +'(';
end;

procedure TForm2.Button3Click(Sender: TObject);
begin
   Edit1.Text:=Edit1.Text + '^';
end;

procedure TForm2.Button4Click(Sender: TObject);
var
  p:double ;
  e:double;
  z: double;
  um:double;
  v: double;
  carac: char;
polo : string;
num: string;
r: double;
a: double;
b: double;
 k: integer;
 d: integer;
 //Q: integer;
 pilha : Stack;
 n: Double;

begin
  v:=0.00000000001;
  um:=1;
  e:= 2.718281;
  p:= 3.14159265  ;
  r:=0;
  n:=0;
  k:=1;
  d:=1;
  z:=10;
  //Q:=0;
  polo:='';
  pilha.top:= 0;

  Empolonesa(Edit1.Text,polo);
  //Edit1.Text:= polo;
 // Edit1.Text:='';

 // for k:=0 to polo.Length do
  while k<=polo.Length do
  begin

    case polo[k] of
    'e': begin
    adicionarS(pilha,e);

      end;
    'P': begin
    adicionarS(pilha,p);

      end;
      '+' : begin

     a:= removerS(pilha);
     b := removerS(pilha);
      // Edit1.Text:= ' ';
     // Edit1.Text:= a.ToString +' '+ b.ToString;

       {$ASMMODE intel }
        asm
        finit
        fld b
        fld a
        fadd //st, st(1)
        fstp r

        end;

         adicionarS(pilha,r);

      end;

    '0'..'9' :begin
        num:= '';
      carac:=polo[k] ;
      Edit1.Text:=polo;
     num:= num + carac;
   //  d:=d+1;
     // k:=k+1;
    while (not IsOperator(polo[k+1])) do
          begin

          carac:= polo[k+1];
          num:=num + carac;
          k:=k+1;
         // d:=d+1;
         end;
  // k:=k+1;
//  Edit1.Text:= Edit1.Text +' '+ num;

    n:=num.ToDouble;
  //  Edit1.Text:= Edit1.Text +' '+ n.ToString;
     adicionarS(pilha,n);

    // a:= pilha.items[pilha.top];
     //b := pilha.items[pilha.top-1];
     // a:= remover(pilha);
     //b := remover(pilha);

     //Edit1.Text:=Edit1.Text +' '+   removerS(pilha).ToString;


     end;

    '-' : begin
        a:= removerS(pilha);
     b := removerS(pilha);

       {$ASMMODE intel }
        asm
        finit
        fld b
        fld a
        fsub //st, st(1)
        fstp r

        end;
        adicionarS(pilha,r);
      end;
  '*': begin
  a:= removerS(pilha);
  b:= removerS(pilha);
   {$ASMMODE intel }
        asm
        finit
        fld b
        fld a
        fmul //st, st(1)
        fstp r

        end;
              adicionarS(pilha,r);
  end;
     '/': begin
      a:= removerS(pilha);
  b:= removerS(pilha);
  {$ASMMODE intel }
        asm
        finit
        fld b
        fld a
        fdiv  // a/b
        fstp r

        end;
adicionarS(pilha,r);

  end;
'^': begin
     a:= removerS(pilha);
 b:= removerS(pilha);
 {$ASMMODE intel }
       asm
      { finit
       fld b
       fld a
       fmul st,st  // a/b
       fstp r  }
       fld a
fld1
fld b
fyl2x // st = st(1)*log2st
fmul
fld st
frndint  // passa para inteiro
fsub st(1), st
fxch
f2xm1
fld1
fadd
fscale
fstp r

       end;
adicionarS(pilha,r);

 end;
'V': begin
a:= removerS(pilha);
b:= removerS(pilha);
{$ASMMODE intel }
  asm
fld1
  fld b
fdiv
fld1
fld a
fyl2x // st = st(1)*log2st
fmul
fld st
frndint  // passa para inteiro
fsub st(1), st
fxch
f2xm1
fld1
fadd
fscale
fstp r

  end;
adicionarS(pilha,r);

end;
 '~': begin

    a:= removerS(pilha);
    {$ASMMODE intel }
       asm
       finit
       fld a
       fchs
       fstp r
       end;
       adicionarS(pilha,r);
       end;
'l': begin
     a:= removerS(pilha);

  {$ASMMODE intel }
        asm
        finit
        fld1
  fld z
  fyl2x       //log de 10 na base 2
  fld1
  fdiv st,st(1)   //1/log de 10 na base 2
  fld a
  fyl2x

  fstp r

        end;
adicionarS(pilha,r);

  end;
'n': begin
     a:= removerS(pilha);

  {$ASMMODE intel }
        asm
        finit
        fld1
  fld e
  fyl2x       //log de 10 na base 2
  fld1
  fdiv st,st(1)   //1/log de 10 na base 2
  fld a
  fyl2x

  fstp r

        end;
adicionarS(pilha,r);

  end;
  's': begin

     a:= removerS(pilha);
      if RadioButton1.Checked= true then
      begin
       a:= a* (p/180)   ;
        end;



  {$ASMMODE intel }
        asm
        finit
  fld a
  fsin
  fstp r

        end;


adicionarS(pilha,r);

  end;
'S': begin

     a:= removerS(pilha);
      {if RadioButton1.Checked= true then
      begin
       a:= a* (p/180)   ;
        end; }
          {$asmode intel}
   asm
      finit
      fld a
      fld1
      fsub
      fld1
      fld a
      fadd
      fmul
      fabs
      fsqrt
      fld a
      fxch
      fpatan
      fstp r

   end;
        if RadioButton1.Checked= true then
      begin
       r:= r* (180/p)   ;
        end;
adicionarS(pilha,r);

  end;
'r': begin
    a:= removerS(pilha);

 {$ASMMODE intel }
       asm
       finit
 fld a
 fsqrt
 fstp r

       end;
adicionarS(pilha,r);

 end;
'c': begin
     a:= removerS(pilha);
                if RadioButton1.Checked= true then
      begin
       a:= a* (p/180)   ;
        end;


  {$ASMMODE intel }
        asm
        finit
  fld a
  fcos
  fstp r

        end;

adicionarS(pilha,r);

  end;
'C': begin
     a:= removerS(pilha);
           {     if RadioButton1.Checked= true then
      begin
       a:= a* (p/180)   ;
        end;  }
          {$ASMMODE intel}
   asm
      finit
      fld a
      ftst
      fstsw ax
      sahf
      je @???

      @ini:

      fld1
      fsubr
      fld a
      fld1
      fadd
      fmul
      fsqrt
      fld a
      fpatan

      jmp @fim
      @???:

      fld v
      fstp a

      jmp @ini
      @fim:
      fstp r
   end;
       if RadioButton1.Checked= true then
      begin
       r:= r* (180/p)   ;
        end;

adicionarS(pilha,r);

  end;

't': begin
     a:= removerS(pilha);
              if RadioButton1.Checked= true then
      begin
       a:= a* (p/180)   ;
        end;

  {$ASMMODE intel }
        asm
        finit
  fld a
  fsincos
  fdiv
  fstp r

        end;


adicionarS(pilha,r);

  end;
'T': begin
     a:= removerS(pilha);
            {  if RadioButton1.Checked= true then
      begin
       a:= a* (p/180)   ;
        end;  }


         { {$ASMMODE intel }
        asm
        finit
  fld a
  fsincos
  fdiv
  fld1
  fdivr
  fstp r

        end; }
          {$asmode intel}
   asm
      finit
      fld a
      fld1
      fpatan
      fstp r
   end;
         if RadioButton1.Checked= true then
      begin
       r:= r* (180/p)   ;
        end;
adicionarS(pilha,r);

  end;
    '!': begin
      a:= removerS(pilha);
      if (a<> 0)and (a<> 1) then
      begin
          {$ASMMODE intel }
        asm
        finit
  fld a
  fld st
  @volta:
  fld1
  fsub
  fcom um
  fstsw AX
 SAHF
 je @fim

  fmul st(1),st
    jmp @volta
      @fim :
      fstp r
      fstp r

        end;
      end;
if (a=0) or (a=1) then
begin
  r:= 1;
  end;
    adicionarS(pilha,r);
    end;
end;
k:=k+1;

        end;
Edit1.Text:= removerS(pilha).ToString();
//Edit1.Text:= Edit1.text+' '+removerS(pilha).ToString();


  end;


procedure TForm2.Button5Click(Sender: TObject);
begin
   Edit1.Text:=Edit1.Text + 'r';
end;

procedure TForm2.Button6Click(Sender: TObject);
begin
   Edit1.Text:=Edit1.Text + 'e^';
end;

procedure TForm2.Button7Click(Sender: TObject);
begin
  if CheckBox1.Checked= true then
        begin
             Edit1.Text:=Edit1.Text + 'T';
        end;
        if CheckBox1.Checked= false then
          begin
   Edit1.Text:=Edit1.Text + 't';
end;
end;

procedure TForm2.Button8Click(Sender: TObject);
begin
   if CheckBox1.Checked= true then
        begin
             Edit1.Text:=Edit1.Text + 'C';
        end;
        if CheckBox1.Checked= false then
          begin
   Edit1.Text:=Edit1.Text + 'c';
end;
end;


procedure TForm2.Button9Click(Sender: TObject);
begin
    if CheckBox1.Checked= true then
        begin
             Edit1.Text:=Edit1.Text + 'S';
        end;
        if CheckBox1.Checked= false then
          begin
   Edit1.Text:=Edit1.Text + 's';
end;
end;


procedure TForm2.CheckBox1Change(Sender: TObject);
begin

end;

procedure TForm2.Button30Click(Sender: TObject);
begin
 Edit1.Text:=Edit1.Text +'n';
end;

procedure TForm2.Button31Click(Sender: TObject);
begin

end;

procedure TForm2.Button32Click(Sender: TObject);
begin
  Edit1.Text:=Edit1.Text +'P';
end;

procedure TForm2.Button33Click(Sender: TObject);
begin

end;

procedure TForm2.Button34Click(Sender: TObject);
begin

end;

procedure TForm2.Button35Click(Sender: TObject);
begin

end;

procedure TForm2.Button36Click(Sender: TObject);
var
   aux : string;
begin
  aux := Edit1.Text;
  Edit1.Text:=aux.Remove(aux.Length-1);
end;

procedure TForm2.Button27Click(Sender: TObject);
begin
   Edit1.Text:=Edit1.Text +'l';
end;

procedure TForm2.Button28Click(Sender: TObject);
begin

end;

procedure TForm2.Button29Click(Sender: TObject);
begin
   Edit1.Text:=Edit1.Text + '!';
end;

procedure TForm2.Button2Click(Sender: TObject);
begin
   Edit1.Text:=Edit1.Text + '^2';
end;

procedure TForm2.Button25Click(Sender: TObject);
begin
  Edit1.Text:=Edit1.Text +'7';
end;

procedure TForm2.Button24Click(Sender: TObject);
begin
  Edit1.Text:=Edit1.Text +'4';
end;

procedure TForm2.Button23Click(Sender: TObject);
begin
  Edit1.Text:=Edit1.Text +'1';
end;

procedure TForm2.Button22Click(Sender: TObject);
begin
  Edit1.Text:=Edit1.Text +'0';
end;

procedure TForm2.Button19Click(Sender: TObject);
begin
  Edit1.Text:=Edit1.Text +'2';
end;

procedure TForm2.Button1Click(Sender: TObject);
begin
  Edit1.Text:=Edit1.Text + 'V';
end;

procedure TForm2.Button17Click(Sender: TObject);
begin
  Edit1.Text:=Edit1.Text +'9';
end;

procedure TForm2.Button18Click(Sender: TObject);
begin
    Edit1.Text:=Edit1.Text +'~';
end;

procedure TForm2.Button16Click(Sender: TObject);
begin
  Edit1.Text:=Edit1.Text +'6';
end;

procedure TForm2.Button15Click(Sender: TObject);
begin
  Edit1.Text:=Edit1.Text +'3';
end;

procedure TForm2.Button14Click(Sender: TObject);
begin
  Edit1.Text:=Edit1.Text +',';
end;

procedure TForm2.Button13Click(Sender: TObject);
begin
  Edit1.Text:=Edit1.Text +'/';
end;

procedure TForm2.Button12Click(Sender: TObject);
begin
  Edit1.Text:=Edit1.Text +'*';
end;

procedure TForm2.Button11Click(Sender: TObject);
begin
  Edit1.Text:=Edit1.Text +'-';
end;

procedure TForm2.Button10Click(Sender: TObject);
begin
  Edit1.Text:=Edit1.Text +'+';
end;

procedure TForm2.Button20Click(Sender: TObject);
begin
  Edit1.Text:=Edit1.Text +'5';
end;

procedure TForm2.Button21Click(Sender: TObject);
begin
  Edit1.Text:=Edit1.Text +'8';
end;

procedure TForm2.Button26Click(Sender: TObject);
begin
  Edit1.Text:=Edit1.Text + '^~1';
end;

procedure TForm2.Edit1Change(Sender: TObject);
begin

end;

procedure TForm2.FormCreate(Sender: TObject);
begin

end;

procedure TForm2.RadioButton1Change(Sender: TObject);
begin

end;



end.

