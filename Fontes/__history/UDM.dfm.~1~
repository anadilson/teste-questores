object DM: TDM
  OnCreate = DataModuleCreate
  Height = 275
  Width = 636
  object FDCon: TFDConnection
    ConnectionName = 'IBLocal'
    Params.Strings = (
      'DriverUnit=Data.DBXFirebird'
      
        'DriverPackageLoader=TDBXDynalinkDriverLoader,DBXFirebirdDriver20' +
        '0.bpl'
      
        'DriverAssemblyLoader=Borland.Data.TDBXDynalinkDriverLoader,Borla' +
        'nd.Data.DbxCommonDriver,Version=20.0.0.0,Culture=neutral,PublicK' +
        'eyToken=91d62ebb5b0d1b1b'
      
        'MetaDataPackageLoader=TDBXFirebirdMetaDataCommandFactory,DbxFire' +
        'birdDriver200.bpl'
      
        'MetaDataAssemblyLoader=Borland.Data.TDBXFirebirdMetaDataCommandF' +
        'actory,Borland.Data.DbxFirebirdDriver,Version=20.0.0.0,Culture=n' +
        'eutral,PublicKeyToken=91d62ebb5b0d1b1b'
      'GetDriverFunc=getSQLDriverINTERBASE'
      'LibraryName=dbxfb.dll'
      'LibraryNameOsx=libsqlfb.dylib'
      'VendorLib=fbclient.dll'
      'VendorLibWin64=fbclient.dll'
      'VendorLibOsx=/Library/Frameworks/Firebird.framework/Firebird'
      'Database=database.fdb'
      'User_Name=sysdba'
      'Password=masterkey'
      'Role=RoleName'
      'MaxBlobSize=-1'
      'LocaleCode=0000'
      'IsolationLevel=ReadCommitted'
      'SQLDialect=3'
      'CommitRetain=False'
      'WaitOnLocks=True'
      'TrimChar=False')
    ResourceOptions.AssignedValues = [rvDirectExecute]
    ResourceOptions.DirectExecute = True
    LoginPrompt = False
    Left = 44
    Top = 16
  end
  object QryAll: TFDQuery
    Connection = FDCon
    Left = 113
    Top = 16
  end
  object QryPesquisa: TFDQuery
    Connection = FDCon
    SQL.Strings = (
      '')
    Left = 339
    Top = 17
  end
  object DtsPesquisa: TDataSource
    DataSet = CdsPesquisa
    Left = 562
    Top = 17
  end
  object DspPesquisa: TDataSetProvider
    DataSet = QryPesquisa
    Left = 414
    Top = 17
  end
  object CdsPesquisa: TClientDataSet
    Aggregates = <>
    FieldDefs = <>
    IndexDefs = <>
    Params = <>
    ProviderName = 'DspPesquisa'
    StoreDefs = True
    Left = 490
    Top = 17
  end
  object FDTrans: TFDTransaction
    Left = 104
    Top = 118
  end
  object FDPhysFBDriverLink: TFDPhysFBDriverLink
    Left = 299
    Top = 118
  end
  object FDGUIxWaitCursor: TFDGUIxWaitCursor
    Provider = 'Forms'
    Left = 184
    Top = 118
  end
end
