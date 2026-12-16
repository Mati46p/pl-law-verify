import PlLaw.Ext

/-! DU/1994/535: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1994_535
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1982/230" => .obowiazujacy
  | "DU/1994/535" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2001/763" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2004/593" => .obowiazujacy
  | "DU/2005/1485" => .obowiazujacy
  | "DU/2006/1225" => .obowiazujacy
  | "DU/2006/1410" => .obowiazujacy
  | "DU/2009/417" => .obowiazujacy
  | "DU/2011/696" => .obowiazujacy
  | "DU/2015/1916" => .obowiazujacy
  | "DU/2017/599" => .obowiazujacy
  | "DU/2019/1026" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2022/1608" => .uchylony
  | "DU/2022/2123" => .uchylony
  | "DU/2023/1448" => .uchylony
  | "DU/2023/1718" => .obowiazujacy
  | "DU/2023/1733" => .obowiazujacy
  | "DU/2023/1938" => .obowiazujacy
  | "DU/2023/1939" => .obowiazujacy
  | "DU/2023/1972" => .obowiazujacy
  | "DU/2023/2105" => .obowiazujacy
  | "DU/2023/2151" => .obowiazujacy
  | "DU/2023/506" => .uchylony
  | "DU/2023/826" => .uchylony
  | "DU/2023/901" => .uchylony
  | "DU/2024/146" => .uchylony
  | "DU/2024/581" => .obowiazujacy
  | "DU/2024/652" => .uchylony
  | "DU/2024/858" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2023/1972"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/1994/535"⟩, ⟨1, "DU/2023/1972"⟩, ⟨11, "DU/2023/1718"⟩, ⟨11, "DU/2015/1916"⟩, ⟨41, "DU/2006/1410"⟩, ⟨76, "DU/2019/1026"⟩, ⟨76, "DU/2001/763"⟩, ⟨79, "DU/2017/599"⟩, ⟨80, "DU/2017/599"⟩, ⟨82, "DU/2001/763"⟩, ⟨88, "DU/2023/1939"⟩, ⟨88, "DU/2023/2151"⟩, ⟨88, "DU/2005/1485"⟩, ⟨88, "DU/1982/230"⟩, ⟨100, "DU/2004/593"⟩, ⟨119, "DU/2024/858"⟩, ⟨119, "DU/2004/2135"⟩, ⟨120, "DU/2006/1225"⟩, ⟨121, "DU/2023/1733"⟩, ⟨121, "DU/2023/1938"⟩, ⟨121, "DU/2023/2105"⟩, ⟨121, "DU/2011/696"⟩, ⟨167, "DU/2024/581"⟩, ⟨167, "DU/2009/417"⟩, ⟨291, "DU/1964/296"⟩, ⟨353, "DU/1964/296"⟩, ⟨360, "DU/2004/593"⟩, ⟨392, "DU/2004/593"⟩, ⟨404, "DU/1964/296"⟩, ⟨417, "DU/1964/296"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2022/2123"⟩, ⟨11, "DU/2022/1608"⟩, ⟨41, "DU/2024/652"⟩, ⟨79, "DU/2023/506"⟩, ⟨100, "DU/2023/901"⟩, ⟨119, "DU/2024/146"⟩, ⟨120, "DU/2023/1448"⟩, ⟨121, "DU/2023/826"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1994_535
