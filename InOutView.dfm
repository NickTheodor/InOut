object Form1: TForm1
  Left = 0
  Top = 0
  BorderStyle = bsSingle
  Caption = #1058#1077#1093#1085#1086#1083#1086#1075#1080#1095#1077#1089#1082#1072#1103' '#1087#1088#1086#1075#1088#1072#1084#1084#1072' '#1085#1072#1089#1090#1088#1086#1081#1082#1080' EKC'
  ClientHeight = 704
  ClientWidth = 1133
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  OnActivate = FormActivate
  OnClose = FormClose
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  PixelsPerInch = 96
  TextHeight = 13
  object PageControl2: TPageControl
    Left = 0
    Top = 32
    Width = 1133
    Height = 672
    ActivePage = TabSheet4
    Align = alBottom
    TabOrder = 0
    object TabSheet4: TTabSheet
      Caption = #1050#1086#1085#1092#1080#1075#1091#1088#1072#1094#1080#1103
      object Panel1: TPanel
        Left = -4
        Top = 0
        Width = 493
        Height = 649
        Caption = 'Panel1'
        TabOrder = 0
        object DBGrid1: TDBGrid
          Left = 1
          Top = 1
          Width = 491
          Height = 369
          Align = alTop
          DataSource = DataSource1
          Options = [dgEditing, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit, dgTitleClick, dgTitleHotTrack]
          TabOrder = 0
          TitleFont.Charset = DEFAULT_CHARSET
          TitleFont.Color = clWindowText
          TitleFont.Height = -11
          TitleFont.Name = 'Tahoma'
          TitleFont.Style = []
          OnCellClick = DBGrid1CellClick
          Columns = <
            item
              Expanded = False
              FieldName = #8470
              Visible = True
            end
            item
              Expanded = False
              FieldName = #1048#1084#1103' '#1086#1073#1098#1077#1082#1090#1072
              Width = 278
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'IP '#1072#1076#1088#1077#1089
              Width = 128
              Visible = True
            end>
        end
        object DBNavigator1: TDBNavigator
          Left = 120
          Top = 376
          Width = 240
          Height = 25
          Hint = ' '
          DataSource = DataSource1
          ParentShowHint = False
          ShowHint = True
          TabOrder = 1
        end
        object mmConnectionLog: TMemo
          Left = 1
          Top = 416
          Width = 491
          Height = 232
          Align = alBottom
          Lines.Strings = (
            'mmConnectionLog')
          ScrollBars = ssVertical
          TabOrder = 2
        end
      end
      object Panel2: TPanel
        Left = 496
        Top = 0
        Width = 629
        Height = 644
        Align = alRight
        Alignment = taRightJustify
        Caption = 'Panel2'
        TabOrder = 1
        object PageControl3: TPageControl
          Left = 1
          Top = 1
          Width = 627
          Height = 642
          ActivePage = TabSheet6
          Align = alRight
          TabOrder = 0
          object TabSheet6: TTabSheet
            Caption = #1042#1093#1086#1076#1099' '#1080' '#1074#1099#1093#1086#1076#1099
            object Panel3: TPanel
              Left = -11
              Top = 1
              Width = 627
              Height = 610
              TabOrder = 0
              DesignSize = (
                627
                610)
              object lbName: TLabel
                Left = 363
                Top = 188
                Width = 80
                Height = 13
                Caption = '<'#1080#1084#1103' '#1086#1073#1098#1077#1082#1090#1072'>'
              end
              object lbIpAddr: TLabel
                Left = 360
                Top = 272
                Width = 59
                Height = 13
                Caption = '<IP '#1072#1076#1088#1077#1089'>'
                Transparent = True
              end
              object Label1: TLabel
                Left = 360
                Top = 14
                Width = 21
                Height = 13
                Caption = #1089#1077#1082'.'
              end
              object Label2: TLabel
                Left = 113
                Top = 58
                Width = 58
                Height = 24
                Caption = #1042#1093#1086#1076#1099
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -20
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object Label3: TLabel
                Left = 435
                Top = 337
                Width = 72
                Height = 24
                Caption = #1042#1099#1093#1086#1076#1099
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -20
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object Label4: TLabel
                Left = 366
                Top = 155
                Width = 43
                Height = 13
                Caption = #1054#1073#1098#1077#1082#1090':'
              end
              object Label6: TLabel
                Left = 364
                Top = 240
                Width = 47
                Height = 13
                Caption = 'IP '#1072#1076#1088#1077#1089':'
              end
              object StringGridInputPorts: TStringGrid
                Left = 35
                Top = 88
                Width = 289
                Height = 520
                ColCount = 3
                RowCount = 20
                TabOrder = 0
              end
              object StringGridOutputPorts: TStringGrid
                Left = 363
                Top = 367
                Width = 202
                Height = 243
                Anchors = [akLeft, akTop, akBottom]
                ColCount = 3
                RowCount = 9
                TabOrder = 1
              end
              object btnStartQuery: TButton
                Left = 35
                Top = 9
                Width = 111
                Height = 25
                Caption = #1053#1072#1095#1072#1090#1100' '#1086#1087#1088#1086#1089
                TabOrder = 2
                OnClick = btnStartQueryClick
              end
              object btnDebug: TButton
                Left = 448
                Top = 9
                Width = 59
                Height = 25
                Hint = #1050#1085#1086#1087#1082#1072' '#1086#1090#1083#1072#1076#1082#1080
                Caption = #1054#1090#1083#1072#1076#1082#1072
                ParentShowHint = False
                ShowHint = True
                TabOrder = 3
                Visible = False
                OnClick = btnDebugClick
              end
              object cbLoopQuery: TCheckBox
                Left = 162
                Top = 13
                Width = 161
                Height = 17
                Caption = #1094#1080#1082#1083#1080#1095#1077#1089#1082#1080#1081' '#1089' '#1080#1085#1090#1077#1088#1074#1072#1083#1086#1084
                TabOrder = 4
                OnClick = cbLoopQueryClick
              end
              object edQueryPeriod: TEdit
                Left = 329
                Top = 11
                Width = 25
                Height = 21
                TabOrder = 5
                Text = '3'
              end
              object BitBtn1: TBitBtn
                Left = 457
                Top = 394
                Width = 75
                Height = 25
                Caption = #1042#1099#1082#1083
                DoubleBuffered = True
                Kind = bkNo
                ParentDoubleBuffered = False
                TabOrder = 6
                OnClick = BitBtn1Click
              end
              object BitBtn2: TBitBtn
                Left = 457
                Top = 418
                Width = 75
                Height = 25
                Caption = #1042#1099#1082#1083
                DoubleBuffered = True
                Kind = bkNo
                ParentDoubleBuffered = False
                TabOrder = 7
                OnClick = BitBtn2Click
              end
              object BitBtn3: TBitBtn
                Left = 457
                Top = 443
                Width = 75
                Height = 25
                Caption = #1042#1099#1082#1083
                DoubleBuffered = True
                Kind = bkNo
                ParentDoubleBuffered = False
                TabOrder = 8
                OnClick = BitBtn3Click
              end
              object BitBtn4: TBitBtn
                Left = 457
                Top = 468
                Width = 75
                Height = 25
                Caption = #1042#1099#1082#1083
                DoubleBuffered = True
                Kind = bkNo
                ParentDoubleBuffered = False
                TabOrder = 9
                OnClick = BitBtn4Click
              end
              object BitBtn6: TBitBtn
                Left = 457
                Top = 519
                Width = 75
                Height = 25
                Caption = #1042#1099#1082#1083
                DoubleBuffered = True
                Kind = bkNo
                ParentDoubleBuffered = False
                TabOrder = 10
                OnClick = BitBtn6Click
              end
              object BitBtn7: TBitBtn
                Left = 457
                Top = 544
                Width = 75
                Height = 25
                Caption = #1042#1099#1082#1083
                DoubleBuffered = True
                Kind = bkNo
                ParentDoubleBuffered = False
                TabOrder = 11
                OnClick = BitBtn7Click
              end
              object BitBtn8: TBitBtn
                Left = 457
                Top = 569
                Width = 75
                Height = 25
                Caption = #1042#1099#1082#1083
                DoubleBuffered = True
                Kind = bkNo
                ParentDoubleBuffered = False
                TabOrder = 12
                OnClick = BitBtn8Click
              end
              object BitBtn5: TBitBtn
                Left = 457
                Top = 493
                Width = 75
                Height = 25
                Caption = #1042#1099#1082#1083
                DoubleBuffered = True
                Kind = bkNo
                ParentDoubleBuffered = False
                TabOrder = 13
                OnClick = BitBtn5Click
              end
            end
          end
          object TabSheetPsp: TTabSheet
            Caption = 'FC16'
            ImageIndex = 1
            DesignSize = (
              619
              614)
            object Label7: TLabel
              Left = 16
              Top = 24
              Width = 128
              Height = 13
              Caption = #1040#1076#1088#1077#1089' '#1087#1077#1088#1074#1086#1075#1086' '#1088#1077#1075#1080#1089#1090#1088#1072':'
            end
            object Label9: TLabel
              Left = 16
              Top = 176
              Width = 119
              Height = 13
              Caption = #1050#1086#1083#1080#1095#1077#1089#1090#1074#1086' '#1088#1077#1075#1080#1089#1090#1088#1086#1074':'
            end
            object edNumReg: TEdit
              Left = 16
              Top = 205
              Width = 57
              Height = 21
              ParentCustomHint = False
              TabOrder = 0
              Text = '22'
            end
            object strGridFunc16: TStringGrid
              Left = 230
              Top = 3
              Width = 171
              Height = 610
              Anchors = [akLeft, akTop, akRight, akBottom]
              ColCount = 2
              RowCount = 23
              Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goRangeSelect, goEditing]
              ScrollBars = ssVertical
              TabOrder = 1
              RowHeights = (
                24
                24
                24
                24
                24
                24
                24
                24
                24
                24
                24
                24
                24
                24
                24
                24
                24
                24
                24
                24
                24
                24
                24)
            end
            object edStartReg16: TEdit
              Left = 16
              Top = 53
              Width = 57
              Height = 21
              TabOrder = 2
              Text = '16'
            end
            object btnPrepareTab: TButton
              Left = 16
              Top = 328
              Width = 142
              Height = 25
              Caption = #1055#1086#1076#1075#1086#1090#1086#1074#1080#1090#1100' '#1090#1072#1073#1083#1080#1094#1091
              TabOrder = 3
              OnClick = btnPrepareTabClick
            end
            object btnGoFunc16: TButton
              Left = 19
              Top = 445
              Width = 142
              Height = 25
              Caption = #1047#1072#1087#1080#1089#1072#1090#1100' '#1088#1077#1075#1080#1089#1090#1088#1099
              TabOrder = 4
              OnClick = btnGoFunc16Click
            end
          end
          object TabSheet1: TTabSheet
            Caption = #1055#1072#1089#1087#1086#1088#1090
            ImageIndex = 2
            object DBCtrlGrid1: TDBCtrlGrid
              Left = -6
              Top = -2
              Width = 625
              Height = 616
              DataSource = DataSource1
              PanelHeight = 205
              PanelWidth = 608
              TabOrder = 0
            end
          end
        end
      end
    end
    object TabSheet5: TTabSheet
      Caption = #1053#1072#1089#1090#1088#1086#1081#1082#1080' '#1087#1086#1076#1082#1083#1102#1095#1077#1085#1080#1103
      ImageIndex = 1
      object Label8: TLabel
        Left = 96
        Top = 44
        Width = 42
        Height = 13
        Caption = 'TCP Port'
      end
      object Label5: TLabel
        Left = 96
        Top = 88
        Width = 92
        Height = 13
        Caption = #1040#1076#1088#1077#1089' '#1091#1089#1090#1088#1086#1081#1089#1090#1074#1072
      end
      object rgModbusType: TRadioGroup
        Left = 19
        Top = 16
        Width = 62
        Height = 105
        Caption = 'Modbus'
        Items.Strings = (
          'TCP'
          'RTU')
        TabOrder = 0
      end
      object EditTCPPort: TEdit
        Left = 160
        Top = 41
        Width = 65
        Height = 21
        TabOrder = 1
        Text = '505'
      end
      object edDeviceAddress: TEdit
        Left = 194
        Top = 85
        Width = 31
        Height = 21
        TabOrder = 2
        Text = '0'
      end
    end
  end
  object Panel4: TPanel
    Left = 0
    Top = 0
    Width = 1133
    Height = 34
    Align = alTop
    TabOrder = 1
    object BitBtnConnect: TBitBtn
      Left = 4
      Top = 5
      Width = 185
      Height = 25
      Hint = #1053#1072#1078#1084#1080#1090#1077' '#1101#1090#1091' '#1082#1085#1086#1087#1082#1091' '#1076#1083#1103' '#1091#1089#1090#1072#1085#1086#1074#1083#1077#1085#1080#1103' '#1080#1083#1080' '#1088#1072#1079#1088#1099#1074#1072' '#1089#1086#1077#1076#1080#1085#1077#1085#1080#1103
      Caption = #1053#1077#1090' '#1089#1086#1077#1076#1080#1085#1077#1085#1080#1103
      DoubleBuffered = True
      Kind = bkNo
      ParentDoubleBuffered = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      OnClick = BitBtnConnectClick
    end
    object cbWriteLog: TCheckBox
      Left = 1037
      Top = 9
      Width = 75
      Height = 17
      Caption = #1051#1086#1075' '#1086#1073#1084#1077#1085#1072
      TabOrder = 1
    end
  end
  object TimerPortsQuery: TTimer
    Enabled = False
    OnTimer = TimerPortsQueryTimer
    Left = 192
    Top = 168
  end
  object ADOConnection1: TADOConnection
    ConnectionString = 
      'Provider=Microsoft.Jet.OLEDB.4.0;User ID=Admin;Data Source=Datab' +
      'ase2.mdb;Mode=ReadWrite|Share Deny None;Persist Security Info=Fa' +
      'lse;Jet OLEDB:System database="";Jet OLEDB:Registry Path="";Jet ' +
      'OLEDB:Database Password="";Jet OLEDB:Engine Type=5;Jet OLEDB:Dat' +
      'abase Locking Mode=1;Jet OLEDB:Global Partial Bulk Ops=2;Jet OLE' +
      'DB:Global Bulk Transactions=1;Jet OLEDB:New Database Password=""' +
      ';Jet OLEDB:Create System Database=False;Jet OLEDB:Encrypt Databa' +
      'se=False;Jet OLEDB:Don'#39't Copy Locale on Compact=False;Jet OLEDB:' +
      'Compact Without Replica Repair=False;Jet OLEDB:SFP=False'
    KeepConnection = False
    LoginPrompt = False
    Provider = 'Microsoft.Jet.OLEDB.4.0'
    Left = 120
    Top = 272
  end
  object ADODataSet1: TADODataSet
    Connection = ADOConnection1
    CursorType = ctStatic
    CommandText = 'select ['#8470'], ['#1048#1084#1103' '#1086#1073#1098#1077#1082#1090#1072'], [IP '#1072#1076#1088#1077#1089'] from ['#1058#1072#1073#1083#1080#1094#1072'1]'
    Parameters = <>
    Left = 352
    Top = 168
  end
  object DataSource1: TDataSource
    DataSet = ADODataSet1
    Left = 336
    Top = 288
  end
  object ClientSocket1: TClientSocket
    Active = False
    ClientType = ctNonBlocking
    Port = 0
    OnConnecting = ClientSocket1Connecting
    OnConnect = ClientSocket1Connect
    OnDisconnect = ClientSocket1Disconnect
    OnRead = ClientSocket1Read
    OnError = ClientSocket1Error
    Left = 56
    Top = 160
  end
end
