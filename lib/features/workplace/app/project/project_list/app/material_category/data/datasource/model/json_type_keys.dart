import 'dart:convert';

/// Tập key JSON mà backend trả về dưới dạng chuỗi thay vì số.
///
/// Backend C# hay serialize các field số (double/int) thành chuỗi khi giá
/// trị null hoặc khi property được khai báo kiểu `object`. Khi đó
/// `json_serializable` sinh code `json[key] as num?` và ném
/// `type 'String' is not a subtype of type 'num?'`.
///
/// Danh sách này được dùng để chuẩn hoá response trước khi parse model.
const Set<String> kNumericJsonKeys = {
  // --- Dùng chung ---
  'ID',
  'ProjectID',
  'STT',
  'ProjectTypeID',
  'StatusVersion',
  'StatusSolution',

  // --- PartListModel ---
  'QtyMin',
  'QtyFull',
  'RemainQuantity',
  'UnitPriceQuote',
  'TotalPriceQuote',
  'AmountExport',
  'StatusPriceRequest',
  'CountChild',
  'ProjectPartListVersionID',
  'PartListTypeID',
  'ParentID',
  'EmployeeIDRequestPrice',
  'CurrencyRateQuote',
  'TotalPriceExchangeQuote',
  'TotalDayLeadTimeQuote',
  'SupplierSaleQuoteID',
  'UnitPriceHistory',
  'TotalHN',
  'TotalHCM',
  'TotalHP',
  'TotalBN',
  'TotalBH',
  'TotalDP',
  'TotalExport',
  'StatusRequest',
  'TargetPrice',
  'LeadTimeTechnical',
  'IsOverQty',
  'UnitPricePurchase',
  'TotalPricePurchase',
  'TotalDayLeadTimePurchase',
  'CurrencyRatePurchase',
  'TotalPriceExchangePurchase',
  'QuantityReturn',
  'Price',
  'Amount',
  'Status',
  'PriceOrder',
  'TotalPriceOrder',
  'Warehouse1',
  'Warehouse2',
  'Warehouse3',
  'Warehouse4',
  'Warehouse6',
  'ProductID',
  'IsSameProductName',
  'IsSameProductCode',
  'IsSameMaker',
  'IsSameUnit',

  // --- VersionModel ---
  'ProjectSolutionID',
  'ApprovedID',
  'ProjectHistoryProblemID',
  'ApprovedTBPID',
  'DepartmentID',

  // --- SolutionModel ---
  'ProjectRequestID',
  'EmployeeApprovedPriceID',
  'EmployeeApprovedPOID',
  'STTRequest',
  'CustomerPriceCost',
};

/// Tập key JSON mà backend có thể trả về dạng chuỗi/số thay vì bool.
///
/// `json_serializable` sinh code `json[key] as bool?` nên giá trị `"True"`,
/// `"false"`, `1`, `0` đều gây `type 'String' is not a subtype of type 'bool?'`.
const Set<String> kBooleanJsonKeys = {
  'IsApprovedTBP',
  'IsApprovedPurchase',
  'IsCheckPrice',
  'IsFix',
  'IsDeleted',
  'IsLeaf',
  'IsNewCode',
  'IsActive',
  'IsApproved',
  'IsConsumable',
  'IsProblem',
  'IsApprovedPrice',
  'IsApprovedPO',
};

/// Tập key JSON kiểu chuỗi trong model — backend có thể trả số thay vì chuỗi
/// (vd TT bị trả bằng số 12), cần ép về String để tránh lỗi ép kiểu ngược lại.
const Set<String> kStringJsonKeys = {
  // --- Dùng chung ---
  'TT',
  'Note',
  'CreatedBy',
  'CreatedDate',
  'UpdatedBy',
  'UpdatedDate',
  'Code',
  'FullNameCreated',
  'ProjectCode',

  // --- PartListModel ---
  'GroupMaterial',
  'Model',
  'ProductCode',
  'Manufacturer',
  'Unit',
  'NameNCCPriceQuote',
  'LeadTimeQuote',
  'StatusPriceRequestText',
  'IsApprovedTBPText',
  'IsApprovedPurchaseText',
  'BillExportCode',
  'SpecialCode',
  'DescriptionVersion',
  'DatePriceRequest',
  'DeadlinePriceRequest',
  'FullNameRequestPrice',
  'DatePriceQuote',
  'DateExpectedQuote',
  'CurrencyQuote',
  'NoteQuote',
  'FullNameQuote',
  'CurrencyCode',
  'IsProductSale',
  'EffectiveDate',
  'CompanyName',
  'ReasonUnPrice',
  'BillCodePurchase',
  'RequestDatePurchase',
  'ExpectedDatePurchase',
  'SupplierNamePurchase',
  'NotePurchase',
  'CurrencyPurchase',
  'LeadTimePurchase',
  'FullNameRequestPurchase',
  'FullNamePurchase',
  'DateImport',
  'BillImportCode',
  'ProductNewCode',
  'VAT',
  'LeadTime',
  'NCC',
  'Quality',
  'OrderDate',
  'ReturnDate',
  'OrderCode',
  'SomeBill',
  'DateSomeBill',
  'StatusText',
  'Reciver',
  'KhoType',

  // --- VersionModel ---
  'ReasonDeleted',
  'ApprovedTBPDate',
  'SolutionName',
  'VersionName',
  'CustomerDemand',
  'ScopeIncluded',
  'ScopeExcluded',
  'ContentError',
  'DepartmentName',
  'ListCodeRequest',
  'ListDepartmentName',
  'ListDetailIDs',
  'ListRequestIDs',
  'StatusVersionText',
  'ProjectTypeCode',
  'ProjectTypeName',
  'CodeNew',

  // --- SolutionModel ---
  'DateSolution',
  'DeadlineSolution',
  'CodeSolution',
  'ContentSolution',
  'PriceReportDeadline',
  'CodeRequest',
  'ProjectName',
};

/// Chuẩn hoá 1 item JSON về đúng kiểu dữ liệu mà model khai báo.
///
/// Backend C# có thể serialize `double`/`int`/`bool` thành chuỗi khi giá
/// trị null hoặc property được khai báo kiểu `object`. `json_serializable`
/// sinh code `json[key] as num?` nên chuỗi sẽ làm ném `TypeError`.
///
/// Ngược lại, field kiểu chuỗi cũng có thể bị backend trả bằng số
/// (vd `"TT": 12`) — cùng cơ chế nhưng ngược chiều.
///
/// Giá trị không parse được (chuỗi rỗng, "null", text tự do) sẽ bị bỏ
/// qua thay vì làm hỏng cả response.
///
/// [raw] không phải Map thì trả về map rỗng.
Map<String, dynamic> normalizeJsonItem(dynamic raw) {
  if (raw is! Map) return const <String, dynamic>{};

  final result = Map<String, dynamic>.from(raw);

  // Field số: chuỗi → num, không parse được thì bỏ field.
  for (final key in kNumericJsonKeys) {
    final value = result[key];
    if (value is String) {
      final parsed = num.tryParse(value.trim());
      if (parsed != null) {
        result[key] = parsed;
      } else {
        result.remove(key);
      }
    }
  }

  // Field bool: chuỗi/number → bool, không parse được thì bỏ field.
  for (final key in kBooleanJsonKeys) {
    final value = result[key];
    if (value is String) {
      final parsed = parseJsonBool(value);
      if (parsed != null) {
        result[key] = parsed;
      } else {
        result.remove(key);
      }
    } else if (value is num) {
      result[key] = value != 0;
    }
  }

  // Field chuỗi: số/bool → String để tránh lỗi ép kiểu ngược chiều.
  for (final key in kStringJsonKeys) {
    final value = result[key];
    if (value is num || value is bool) {
      result[key] = value.toString();
    }
  }

  return result;
}

/// Parse chuỗi thành bool theo nhiều dạng backend hay dùng.
/// Trả về null nếu không nhận diện được.
bool? parseJsonBool(String raw) {
  final text = raw.trim().toLowerCase();
  if (text == 'true' || text == '1' || text == 'yes') return true;
  if (text == 'false' || text == '0' || text == 'no') return false;
  return null;
}

/// Bóc ra list item thô từ nhiều format response khác nhau.
///
/// Hỗ trợ: list trực tiếp, `{ data: [...] }`, `{ data: { items: [...] } }`.
List<dynamic> extractJsonItemList(dynamic json) {
  if (json is List) return json;
  if (json is Map) {
    final data = json['data'];
    if (data is List) return data;
    if (data is Map) {
      final items = data['items'] ?? data['Items'] ?? data['list'];
      if (items is List) return items;
    }
  }
  return const [];
}

/// Parse 1 chuỗi JSON thành Map. Trả về null nếu không parse được.
Map<String, dynamic>? decodeJsonMap(String raw) {
  try {
    final decoded = jsonDecode(raw);
    return decoded is Map ? Map<String, dynamic>.from(decoded) : null;
  } catch (_) {
    return null;
  }
}
