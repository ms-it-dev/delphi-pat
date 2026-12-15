unit frmOutput_U;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.Imaging.jpeg,
  Vcl.ExtCtrls, Vcl.ComCtrls;

type
  TForm4 = class(TForm)
    btnHome: TButton;
    btnClose: TButton;
    pnlTuckShopCalculator: TPanel;
    ImgCash: TImage;
    ImgCalculator: TImage;
    btnSaleSummary: TButton;
    redReceipt: TRichEdit;
    btnClearReceipt: TButton;
    procedure FormActivate(Sender: TObject);
    procedure btnHomeClick(Sender: TObject);
    procedure btnCloseClick(Sender: TObject);
    procedure btnSaleSummaryClick(Sender: TObject);
    procedure btnClearReceiptClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form4: TForm4;

implementation

{$R *.dfm}
uses
  frmMain_U, frmProcessing_U;

procedure TForm4.btnClearReceiptClick(Sender: TObject);
begin
  redReceipt.Lines.Clear;
end;

procedure TForm4.btnCloseClick(Sender: TObject);
begin
  frmProcessing_U.Form3.Close;
  frmMain_U.Form1.Close;
  Form4.CloseModal;
end;

procedure TForm4.btnHomeClick(Sender: TObject);
begin
  frmMain_U.Form1.Show;
end;

procedure TForm4.btnSaleSummaryClick(Sender: TObject);       // Creates and displays the final sales receipt
var
  i: Integer;
  sLine, sProduct, sQty, sPrice, sTotal, sName: string;
  iPos: Integer;
begin
  redReceipt.Clear;  // Clears the previous receipt before creating a new one

  // Displays the tuck shop's name and school details
  redReceipt.Lines.Add(#9+#9+'  '+'TUCK SHOP');
  redReceipt.Lines.Add(#9+'  '+'Vredenburg High School');
  redReceipt.Lines.Add('');
  redReceipt.Lines.Add('TEL:'+'               '+'022 713 1151');

  // Changes the user's name to lowercase to create the email addres
  sUser := LowerCase(sUser);

  for i := 1 to Length(sName) do
  begin
    if sName[i] = ' ' then
    begin
      Delete(sName,i,1);

    end;
  end;
  redReceipt.Lines.Add('EMAIL:           '+ (sUser + '@gmail.com')) ;

  // Displays the date and time of the sale and the headings for the product information
  redReceipt.Lines.Add('DATE&TIME:   ' + sDate+ '    '+ sTime);
  redReceipt.Lines.Add('');
  redReceipt.Lines.Add('PRODUCT             QTY  PRICE  TOTAL') ;
  redReceipt.Lines.Add('--------------------------------------');

  // Add the products to the receipt
  sLine := frmProcessing_U.sReceiptText;

   // Repeats until all the saved product information has been processed
  while sLine <> '' do
  begin    // Finds the position of the next line break
    iPos := Pos(#13, sLine);

    if iPos > 0 then
    begin  // Copies the product information before the line break
      sProduct := Copy(sLine, 1, iPos - 1);
      Delete(sLine, 1, iPos);
    end
    else
    begin      // Uses the remaining text if there are no more line breaks
      sProduct := sLine;
      sLine := '';
    end;

    redReceipt.Lines.Add(sProduct);
    // Separate the products
    redReceipt.Lines.Add('--------------------------------------');
  end;

  // Displays the total amount for the sale, including VAT
  redReceipt.Lines.Add('');
  redReceipt.Lines.Add('TOTAL: ' +
    FloatToStrF(frmProcessing_U.rTotalIncl, ffCurrency, 8, 2));

     // Receipt totals
  redReceipt.Lines.Add('');
  redReceipt.Lines.Add('TOTAL ITEMS: ' +
    IntToStr(frmProcessing_U.iTotalItems));

    // Displays the final amount that the customer must pay
  redReceipt.Lines.Add('TOTAL DUE:   ' +
    FloatToStrF(frmProcessing_U.rTotalIncl, ffCurrency, 8, 2));

  redReceipt.Lines.Add('VAT (15%)');

  // Displays the thank-you message at the bottom of the receipt and the cashier user
  redReceipt.Lines.Add('');
  redReceipt.Lines.Add('CASHIER: '+sUser);
  redReceipt.Lines.Add('');
  redReceipt.Lines.Add('======================================');
  redReceipt.Lines.Add('     THANKS FOR SHOPPING WITH US!');
  redReceipt.Lines.Add('======================================');
end;

procedure TForm4.FormActivate(Sender: TObject);
begin
  frmProcessing_U.Form3.Hide;

end;

end.
