unit frmMain_U;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.Imaging.jpeg,
  Vcl.ExtCtrls;

type
  TForm1 = class(TForm)
    btnNext: TButton;
    pnlTuckShopCalculator: TPanel;
    ImgCash: TImage;
    ImgCalculator: TImage;
    pnlDetails: TPanel;
    grpUser: TGroupBox;
    lblUser: TLabel;
    edtUser: TEdit;
    grpDateTime: TGroupBox;
    lblDate: TLabel;
    lblTime: TLabel;
    edtDate: TEdit;
    edtTime: TEdit;
    lblWelcome: TLabel;
    lblDetail: TLabel;
    lblNext: TLabel;
    procedure btnNextClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form1: TForm1;
  sUser, sDate, sTime : string;

implementation

{$R *.dfm}
uses
  frmProcessing_U, frmOutput_U;

procedure TForm1.btnNextClick(Sender: TObject);
var
  i: Integer;
begin
  sUser := edtUser.Text;
  sDate := edtDate.Text;
  sTime := edtTime.Text;

  // Check that all fields have been completed
  if (sUser = '') or (sDate = '') or (sTime = '') then
  begin
    ShowMessage('Please enter your name, date and time.');
  end
  else
  begin // Check that the date has 10 characters
    if Length(sDate) <> 10 then
    begin
      ShowMessage('Date must be DD/MM/YYYY.');
    end
    else
    begin  // Check that the slashes are in the correct positions
      if (sDate[3] <> '/') or (sDate[6] <> '/') then
      begin
        ShowMessage('Date must be DD/MM/YYYY.');
      end
      else
      begin   // Check that the other date characters are numbers
        for i := 1 to 10 do
        begin
          if (i <> 3) and (i <> 6) then
          begin
            if not (sDate[i] in ['0'..'9']) then
            begin
              ShowMessage('Date must be DD/MM/YYYY.');
            end;
          end;
        end;

        if Length(sTime) <> 5 then // Check that the time has 5 characters
        begin
          ShowMessage('Time must be HH:MM.');
        end
        else
        begin  // Check that the colon is in the correct position
          if sTime[3] <> ':' then
          begin
            ShowMessage('Time must be HH:MM.');
          end
          else
          begin  // Check that the other time characters are numbers
            for i := 1 to 5 do
            begin
              if i <> 3 then
              begin
                if not (sTime[i] in ['0'..'9']) then
                begin
                  ShowMessage('Time must be HH:MM.');
                end;
              end;
            end;

            frmProcessing_U.Form3.Show;
          end;
        end;
      end;
    end;
  end;
end;
procedure TForm1.FormActivate(Sender: TObject);
begin
  frmProcessing_U.Form3.Hide;
  frmOutput_U.Form4.Hide;
end;

end.
