import PlLaw.Ext

/-! DU/2021/1997: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2021_1997
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1997/593" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/2001/1371" => .obowiazujacy
  | "DU/2011/151" => .obowiazujacy
  | "DU/2011/814" => .obowiazujacy
  | "DU/2015/1273" => .obowiazujacy
  | "DU/2015/2183" => .obowiazujacy
  | "DU/2015/541" => .obowiazujacy
  | "DU/2016/2001" => .obowiazujacy
  | "DU/2017/59" => .obowiazujacy
  | "DU/2018/957" => .obowiazujacy
  | "DU/2019/1175" => .uchylony
  | "DU/2019/53" => .obowiazujacy
  | "DU/2019/730" => .obowiazujacy
  | "DU/2020/1517" => .obowiazujacy
  | "DU/2021/1005" => .obowiazujacy
  | "DU/2021/1082" => .uchylony
  | "DU/2021/1212" => .uchylony
  | "DU/2021/1641" => .obowiazujacy
  | "DU/2021/1660" => .uchylony
  | "DU/2021/1981" => .obowiazujacy
  | "DU/2021/450" => .uchylony
  | "DU/2021/584" => .uchylony
  | "DU/2021/619" => .obowiazujacy
  | "DU/2021/694" => .obowiazujacy
  | "DU/2021/720" => .obowiazujacy
  | "DU/2021/919" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2021/1005"⟩, ⟨0, "DU/2001/1371"⟩, ⟨55, "DU/2021/463"⟩, ⟨55, "DU/2021/694"⟩, ⟨55, "DU/2021/720"⟩, ⟨55, "DU/2021/1641"⟩, ⟨55, "DU/1997/602"⟩, ⟨88, "DU/1997/593"⟩, ⟨89, "DU/2011/151"⟩, ⟨108, "DU/1974/141"⟩, ⟨162, "DU/2015/541"⟩, ⟨162, "DU/2015/2183"⟩, ⟨162, "DU/2016/2001"⟩, ⟨162, "DU/2018/957"⟩, ⟨163, "DU/2015/1273"⟩, ⟨164, "DU/2018/957"⟩, ⟨164, "DU/2019/730"⟩, ⟨164, "DU/2020/1517"⟩, ⟨165, "DU/2019/53"⟩, ⟨206, "DU/2021/619"⟩, ⟨206, "DU/2021/1981"⟩, ⟨206, "DU/2011/814"⟩, ⟨266, "DU/2017/59"⟩, ⟨267, "DU/2017/59"⟩, ⟨268, "DU/2017/59"⟩, ⟨269, "DU/2017/59"⟩, ⟨270, "DU/2017/59"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2021/919"⟩, ⟨55, "DU/2021/450"⟩, ⟨88, "DU/2019/1175"⟩, ⟨89, "DU/2021/1212"⟩, ⟨165, "DU/2021/1660"⟩, ⟨206, "DU/2021/584"⟩, ⟨266, "DU/2021/1082"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2021_1997
