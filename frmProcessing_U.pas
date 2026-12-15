unit frmProcessing_U;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.ExtCtrls,
  Vcl.Imaging.jpeg, Vcl.Samples.Spin, Vcl.Grids, Vcl.ComCtrls;

type
  TForm3 = class(TForm)
    btnNext: TButton;
    btnBack: TButton;
    pnlDetails: TPanel;
    Image1: TImage;
    Image2: TImage;
    GroupBox1: TGroupBox;
    Label1: TLabel;
    Label2: TLabel;
    edtDate2: TEdit;
    edtTime2: TEdit;
    GroupBox2: TGroupBox;
    Label3: TLabel;
    edtUser2: TEdit;
    btnAdd: TButton;
    grpSaleSummary: TGroupBox;
    lblCurrentSale: TLabel;
    redCurrentSale: TRichEdit;
    grpItem: TGroupBox;
    lblItem: TLabel;
    lblQuantity: TLabel;
    cbItem: TComboBox;
    SedQuantity: TSpinEdit;
    pnlItemDetails: TPanel;
    Label6: TLabel;
    ImgItem: TImage;
    cmbProduct: TComboBox;
    lblProduct: TLabel;
    btnProduct: TButton;
    btnDetails: TButton;
    lblCode: TLabel;
    lblName: TLabel;
    lblPriceIncl: TLabel;
    lblPriceExcl: TLabel;
    lblVAT: TLabel;
    lblWholesale: TLabel;
    lblProfit: TLabel;
    lblTotalItems: TLabel;
    lblTotalInclVat: TLabel;
    lblTotalExclVat: TLabel;
    lblTotalVAT: TLabel;
    lblTotalWholeSale: TLabel;
    lblTotalProfit: TLabel;
    btnSaleSummary: TButton;
    btnClearDetails: TButton;
    btnClearCurrentSale: TButton;
    btnClearSaleSummary: TButton;
    btnClearAll: TButton;
    btnProcessPayment: TButton;
    lblCheckout: TLabel;
    lblProcessPayment: TLabel;
    procedure FormActivate(Sender: TObject);
    procedure btnBackClick(Sender: TObject);
    procedure btnNextClick(Sender: TObject);
    procedure btnProductClick(Sender: TObject);
    procedure btnDetailsClick(Sender: TObject);
    procedure btnAddClick(Sender: TObject);
    procedure btnSaleSummaryClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure btnClearDetailsClick(Sender: TObject);
    procedure btnClearCurrentSaleClick(Sender: TObject);
    procedure btnClearSaleSummaryClick(Sender: TObject);
    procedure btnClearAllClick(Sender: TObject);
    procedure btnProcessPaymentClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form3: TForm3;
  rPriceInclVAT, rVat,rPriceIncl,rVatAmount,rProfit,rPriceExcl,rWholesaleIncl,rWholesaleExcl : real;
  sProduct,sCode : string;
  iNum, iQty : integer;
  iTotalItems : Integer;
  rTotalIncl, rTotalExcl, rTotalVat, rTotalWholesale, rTotalProfit : Real;
  sReceiptText: string;

implementation

{$R *.dfm}
{ Provided Code... DO NOT DELETE }
uses
  frmMain_U, frmOutput_U;
procedure TForm3.btnAddClick(Sender: TObject);
var
  sItem : string;
  iQty, i, iNumber : Integer;
  rPriceInclVAT, rPriceExclVAT : real;
begin

  // Calculate the price excluding VAT
  rPriceExcl := rPriceIncl / 1.15  ;
  rWholesaleExcl := rWholesaleIncl / 1.15;

  // Calculate the VAT amount and profit
  rVatAmount := rPriceIncl - rPriceExcl;
  rProfit := rPriceExcl - rWholesaleExcl;

  // Clear the product details from the screen
  lblCode.Caption:='';
  lblName.Caption:='';
  lblPriceIncl.Caption:='';
  lblPriceExcl.Caption:='';
  lblVAT.Caption:='';
  lblWholesale.Caption:='';
  lblProfit.Caption :='';
  ImgItem.Picture := nil;

  // Get the quantity selected by the user and determine the next item number
  iQty := SedQuantity.Value;
  iNumber := redCurrentSale.Lines.Count + 1;

  //Calculates the Total Items that was bought
  iTotalItems := iTotalItems + iQty;

  // calculates the total sale amounts
  rTotalIncl := rTotalIncl + (rPriceIncl * iQty);
  rTotalExcl := rTotalExcl + (rPriceExcl * iQty);
  rTotalVat := rTotalVat + (rVatAmount * iQty);
  rTotalWholesale := rTotalWholesale + (rWholesaleExcl * iQty);
  rTotalProfit := rTotalProfit + (rProfit * iQty);

  // Add the product details to the current sale
  redCurrentSale.Lines.Add(IntToStr(iNumber)+'______'+sCode+'_____'+sProduct+' '+IntToStr(iQty)+'_______'+FloatToStrF(rPriceIncl * iQty,ffCurrency,8,2)+'_________'+FloatToStrF(rPriceExcl * iQty,ffCurrency,8,2));

  // Add the product information to the receipt text
  sReceiptText := sReceiptText +
  sProduct + IntToStr(iQty) + '  ' +
  FloatToStrF(rPriceIncl, ffCurrency, 8, 2) + '  ' +
  FloatToStrF(rPriceIncl * iQty, ffCurrency, 8, 2) + #13;


end;

procedure TForm3.btnBackClick(Sender: TObject);
begin
  frmMain_U.Form1.Show;
end;


procedure TForm3.btnClearAllClick(Sender: TObject);
begin
  cbItem.Text := '';
  cmbProduct.Text := '';
  SedQuantity.Value := 0;

  lblCode.Caption := '';
  lblName.Caption := '';
  lblPriceIncl.Caption := '';
  lblPriceExcl.Caption := '';
  lblVAT.Caption := '';
  lblWholesale.Caption := '';
  lblProfit.Caption := '';
  ImgItem.Picture := nil;

  redCurrentSale.Clear;

  iTotalItems := 0;
  rTotalIncl := 0;
  rTotalExcl := 0;
  rTotalVat := 0;
  rTotalWholesale := 0;
  rTotalProfit := 0;

  lblTotalItems.Caption := 'Total Items: 0';
  lblTotalInclVat.Caption := 'Total (Incl.VAT): R0.00';
  lblTotalExclVat.Caption := 'Total (Excl.VAT): R0.00';
  lblTotalVAT.Caption := 'Total VAT: R0.00';
  lblTotalWholeSale.Caption := 'Total Wholesale cost: R0.00';
  lblTotalProfit.Caption := 'Total Profit: R0.00';
end;

procedure TForm3.btnClearCurrentSaleClick(Sender: TObject);
begin
  redCurrentSale.Lines.Clear;
  redCurrentSale.Lines.Add('No.    Code    Item                Qty     Price(Incl.VAT) Price(Excl.VAT)'
)

end;

procedure TForm3.btnClearDetailsClick(Sender: TObject);
begin
  lblCode.Caption := '';
  lblName.Caption := '';
  lblPriceIncl.Caption := '';
  lblPriceExcl.Caption := '';
  lblVAT.Caption := '';
  lblWholesale.Caption := '';
  lblProfit.Caption := '';
  ImgItem.Picture := nil;

end;

procedure TForm3.btnClearSaleSummaryClick(Sender: TObject);
begin
  iTotalItems := 0;
  rTotalIncl := 0;
  rTotalExcl := 0;
  rTotalVat := 0;
  rTotalWholesale := 0;
  rTotalProfit := 0;

  lblTotalItems.Caption :=     'Total Items:            0';
  lblTotalInclVat.Caption :=   'Total (Incl.VAT):     R0.00';
  lblTotalExclVat.Caption :=   'Total (Excl.VAT):     R0.00';
  lblTotalVAT.Caption :=       'Total VAT:            R0.00';
  lblTotalWholeSale.Caption := 'Total Wholesale cost: R0.00';
  lblTotalProfit.Caption :=    'Total Profit:         R0.00';

end;

procedure TForm3.btnNextClick(Sender: TObject);
begin
  frmOutput_U.Form4.Show;
end;



procedure TForm3.FormActivate(Sender: TObject);
begin
 frmMain_U.Form1.Hide;
end;

procedure TForm3.FormCreate(Sender: TObject);
begin
  iTotalItems := 0;
  rTotalIncl := 0.0;
  rTotalExcl := 0.0;
  rTotalVat := 0.0;
  rTotalWholesale := 0.0;
  rTotalProfit := 0.0;

end;

procedure TForm3.btnProcessPaymentClick(Sender: TObject);
var
  rAmountPaid, rChange: Real;
  sInput: string;
begin
  // Ask the customer how much they are paying
  sInput := InputBox('Enter Payment', 'Enter amount paid (R):', '0.00');

  // Check the amount entered
  rAmountPaid := StrToFloatDef(sInput, 0);

  if rAmountPaid < rTotalIncl then
    ShowMessage('Unsuccessful payment. Please enter enough money.')
  else
  begin
    rChange := rAmountPaid - rTotalIncl;

    ShowMessage('Payment successful!' + #13+
      'Total: R' + FormatFloat('0.00', rTotalIncl) + #13+
      'Change: R' + FormatFloat('0.00', rChange));
  end;
end;

procedure TForm3.btnProductClick(Sender: TObject);
var
sItems : string ;
begin

  cmbProduct.Items.Clear;
  sProduct := cmbProduct.Text;
  cmbProduct.Text:='';
  SedQuantity.Value := 0;

  if cbItem.Text = 'Chips' then
  begin
  cmbProduct.Text := 'Choose from list';
    cmbProduct.Items.Add('Flings               ');
    cmbProduct.Items.Add('Fritos               ');
    cmbProduct.Items.Add('Nik Naks             ');
    cmbProduct.Items.Add('Doritos Cool Ranch   ');
    cmbProduct.Items.Add('Doritos Nacho Chees  ');
    cmbProduct.Items.Add('Lays Classic         ');
    cmbProduct.Items.Add('Lays BBQ             ');
  end;

  if cbItem.Text ='Cooldrinks' then
  begin
  cmbProduct.Text := 'Choose from list';
    cmbProduct.Items.Add('Coke                 ');
    cmbProduct.Items.Add('Pepsi                ');
    cmbProduct.Items.Add('Sprite               ');
    cmbProduct.Items.Add('Fanta                ');
    cmbProduct.Items.Add('CreamSoda            ');
    cmbProduct.Items.Add('Stoney               ');
  end;

  if cbItem.Text = 'Sandwiches' then
  begin
  cmbProduct.Text := 'Choose from list';
    cmbProduct.Items.Add('Toasted Chees&Toamato');
    cmbProduct.Items.Add('Chicken Mayo         ');
    cmbProduct.Items.Add('Ham&Chees            ');
    cmbProduct.Items.Add('Bacon&Egg            ');
  end;

  if cbItem.Text = 'Chocolates' then
  begin
  cmbProduct.Text := 'Choose from list';
    cmbProduct.Items.Add('Bar One              ');
    cmbProduct.Items.Add('Five Star            ');
    cmbProduct.Items.Add('Tex                  ');
    cmbProduct.Items.Add('Lunch Bar            ');
  end;

  if cbItem.Text = 'Fruit' then
  begin
  cmbProduct.Text := 'Choose from list';
    cmbProduct.Items.Add('Bananna              ');
    cmbProduct.Items.Add('Apple                ');
  end;

  if cbItem.Text = 'Water' then
  begin
  cmbProduct.Text := 'Choose from list';
    cmbProduct.Items.Add('Regular              ');
    cmbProduct.Items.Add('Flavored             ');

  end;
end;

procedure TForm3.btnDetailsClick(Sender: TObject);
var
iNum, iQty: Integer;
 sProductCode : string;
 rPriceInclVAT : real;


begin

  sProduct := cmbProduct.Text;
  sCode := '';
  rWholesaleIncl := 0;
  rPriceIncl := 0;

  iQty := SedQuantity.Value;


  if sProduct = 'Flings               ' then
  begin
    sCode := 'C1' ;
    rPriceIncl := 9;
    rWholesaleIncl := 7;

    ImgItem.Picture.LoadFromFile('images\Chips Flings.jpg');
  end
  else if sProduct = 'Fritos               ' then
  begin
    sCode := 'C2';
    rPriceIncl := 9;
    rWholesaleIncl:= 8;

    ImgItem.Picture.LoadFromFile('images\Chips Fritos.jpg');
  end
  else if sProduct = 'Nik Naks             ' then
  begin
    sCode := 'C3';
    rPriceIncl := 2;
    rWholesaleIncl := 1.50;

    ImgItem.Picture.LoadFromFile('images\Chips Nik Naks.jpg');
  end
  else if sProduct = 'Doritos Cool Ranch   ' then
  begin
    rPriceIncl := 15;
    rWholesaleIncl := 12.50;
    sCode := 'C4';

    ImgItem.Picture.LoadFromFile('images\Chips Doritos Blue.jpg');
  end
  else if sProduct = 'Doritos Nacho Chees  ' then
  begin
    sCode := 'C5';
    rPriceIncl := 15;
    rWholesaleIncl :=12.50;

    ImgItem.Picture.LoadFromFile('images\Chips Doritos Red.jpg');
  end
  else if sProduct = 'Lays Classic         ' then
  begin
     sCode := 'C6';
    rPriceIncl := 15;
    rWholesaleIncl := 13;

    ImgItem.Picture.LoadFromFile('images\Chips Lays Yellow.jpg');
  end
  else if sProduct = 'Lays BBQ             ' then
  begin
    sCode := 'C7';
    rPriceIncl := 15;
    rWholesaleIncl := 13;

    ImgItem.Picture.LoadFromFile('images\Chips Lays Black.jpg');
  end
  else if sProduct = 'Coke                 ' then
  begin
    sCode := 'D1';
    rPriceIncl := 20;
    rWholesaleIncl := 18;

    ImgItem.Picture.LoadFromFile('images\Coke.jpg');
  end
  else if sProduct = 'Pepsi                ' then
  begin
    sCode := 'D2';
    rPriceIncl := 20;
    rWholesaleIncl := 18;

    ImgItem.Picture.LoadFromFile('images\Pepsi.jpg');
  end
  else if sProduct = 'Sprite               ' then
  begin
    sCode := 'D3';
    rPriceIncl := 20;
    rWholesaleIncl := 18;

    ImgItem.Picture.LoadFromFile('images\Sprite.jpg');
  end
  else if sProduct = 'Fanta                ' then
  begin
    sCode := 'D4';
    rPriceIncl := 20;
    rWholesaleIncl := 18;

    ImgItem.Picture.LoadFromFile('images\Fanta.jpg');
  end
  else if sProduct = 'CreamSoda            ' then
  begin
     sCode := 'D5';
    rPriceIncl := 20;
    rWholesaleIncl := 18;

    ImgItem.Picture.LoadFromFile('images\CreamSoda.jpg');
  end
  else if sProduct = 'Stoney               ' then
  begin
    sCode := 'D6';
    rPriceIncl := 20;
    rWholesaleIncl := 18;

    ImgItem.Picture.LoadFromFile('images\Stoney.jpg');
  end
  else if sProduct = 'Toasted Chees&Toamato'  then
  begin
    sCode := 'S1';
    rPriceIncl := 35;
    rWholesaleIncl := 30;

    ImgItem.Picture.LoadFromFile('images\Toasted Cheese&Tomato.jpg');
  end
  else if sProduct = 'Chicken Mayo         ' then
  begin
    sCode := 'S2' ;
    rPriceIncl := 35;
    rWholesaleIncl := 30;

    ImgItem.Picture.LoadFromFile('images\Chicken mayo.jpg');
  end
  else if sProduct = 'Ham&Chees            ' then
  begin
    sCode := 'S3' ;
    rPriceIncl := 25;
    rWholesaleIncl := 20;

    ImgItem.Picture.LoadFromFile('images\Ham&Cheese.jpg');
  end
  else if sProduct = 'Bacon&Egg            ' then
  begin
    sCode := 'S4';
    rPriceIncl := 40;
    rWholesaleIncl := 35;

    ImgItem.Picture.LoadFromFile('images\Bacon&Egg.jpg');
  end
  else if sProduct = 'Bar One              ' then
  begin
    sCode := 'B1';
    rPriceIncl := 18;
    rWholesaleIncl := 16;

    ImgItem.Picture.LoadFromFile('images\Bar One.jpg');
  end
  else if sProduct = 'Tex                  ' then
  begin
    sCode := 'B2';
    rPriceIncl := 15;
    rWholesaleIncl := 13.50;

    ImgItem.Picture.LoadFromFile('images\Tex.jpg');
  end
  else if sProduct = 'Five Star            ' then
  begin
    sCode := 'B3' ;
    rPriceIncl :=  18;
    rWholesaleIncl := 16;

    ImgItem.Picture.LoadFromFile('images\Five Star.jpg');
  end
  else if sProduct = 'Lunch Bar            ' then
  begin
    sCode := 'B4';
    rPriceIncl := 18;
    rWholesaleIncl := 16;

    ImgItem.Picture.LoadFromFile('images\Lunch Bar.jpg');
  end
  else if sProduct = 'Bananna              ' then
  begin
    sCode := 'F1';
    rPriceIncl := 4;
    rWholesaleIncl := 3;

    ImgItem.Picture.LoadFromFile('images\Bananna.jpg');
  end
  else if sProduct = 'Apple                ' then
  begin
    sCode := 'F2';
    rPriceIncl := 7;
    rWholesaleIncl := 5;

    ImgItem.Picture.LoadFromFile('images\Apple.jpg');
  end
  else if sProduct = 'Regular              ' then
  begin
    sCode := 'W1';
    rPriceIncl := 9;
    rWholesaleIncl := 7.50;

    ImgItem.Picture.LoadFromFile('images\Regular.jpg');
  end
  else if sProduct = 'Flavored             ' then
  begin
    sCode := 'W2'    ;
    rPriceIncl := 13;
    rWholesaleIncl := 11;

    ImgItem.Picture.LoadFromFile('images\Flavored.jpg');
  end;


   rPriceExcl := rPriceIncl / 1.15  ;
  rWholesaleExcl := rWholesaleIncl / 1.15;
  rVatAmount := rPriceIncl - rPriceExcl;
  rProfit := rPriceExcl - rWholesaleExcl;

  lblCode.Caption :=      'Code' +#9+#9+ sCode;
  lblName.Caption :=      'Name' +#9+#9+ sProduct;
  lblPriceIncl.Caption := 'PriceIncl.VAT' +#9+ FloatToStrF(rPriceIncl,ffCurrency, 8,2);
  lblPriceExcl.Caption := 'PriceExcl.VAT' +#9+ FloatToStrF(rPriceExcl,ffCurrency, 8,2);
  lblVAT.Caption :=       'VAT' +#9+#9+ FloatToStrF(rVatAmount,ffCurrency, 8,2);
  lblWholesale.Caption := 'Wholesale Price' +#9+ FloatToStrF(rWholesaleIncl,ffCurrency,8,2);
  lblProfit.Caption :=    'Profit' +#9+#9+ FloatToStrF(rProfit,ffCurrency,8,2);


end;



procedure TForm3.btnSaleSummaryClick(Sender: TObject);
begin
  lblTotalItems.Caption := 'Total Items: ' + IntToStr(iTotalItems);
  lblTotalInclVat.Caption := 'Total (Incl.VAT): ' + FloatToStrF(rTotalIncl, ffCurrency, 8, 2);
  lblTotalExclVat.Caption := 'Total (Excl.VAT): ' + FloatToStrF(rTotalExcl, ffCurrency, 8, 2);
  lblTotalVAT.Caption := 'Total VAT: ' + FloatToStrF(rTotalVat, ffCurrency, 8, 2);
  lblTotalWholeSale.Caption := 'Total Wholesale cost: ' + FloatToStrF(rTotalWholesale, ffCurrency, 8, 2);
  lblTotalProfit.Caption := 'Total Profit: ' + FloatToStrF(rTotalProfit, ffCurrency, 8, 2);
end;

end.

end.
