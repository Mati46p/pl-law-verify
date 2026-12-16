import PlLaw.Ext

/-! DU/2025/1302: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2025_1302
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2001/734" => .obowiazujacy
  | "DU/2002/1204" => .obowiazujacy
  | "DU/2003/2255" => .obowiazujacy
  | "DU/2004/535" => .obowiazujacy
  | "DU/2004/593" => .obowiazujacy
  | "DU/2006/1043" => .obowiazujacy
  | "DU/2010/1427" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2016/195" => .obowiazujacy
  | "DU/2018/9" => .obowiazujacy
  | "DU/2019/1622" => .obowiazujacy
  | "DU/2019/1818" => .obowiazujacy
  | "DU/2022/1" => .obowiazujacy
  | "DU/2022/2243" => .obowiazujacy
  | "DU/2023/1234" => .obowiazujacy
  | "DU/2024/858" => .obowiazujacy
  | "DU/2024/859" => .obowiazujacy
  | "DU/2025/1302" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨2, "DU/2003/2255"⟩, ⟨18, "DU/2006/1043"⟩, ⟨38, "DU/2002/1204"⟩, ⟨39, "DU/2012/1529"⟩, ⟨62, "DU/1997/553"⟩, ⟨66, "DU/2023/1234"⟩, ⟨72, "DU/2003/2255"⟩, ⟨73, "DU/2016/195"⟩, ⟨74, "DU/2022/1"⟩, ⟨75, "DU/2001/734"⟩, ⟨76, "DU/2024/859"⟩, ⟨77, "DU/2010/1427"⟩, ⟨78, "DU/2001/627"⟩, ⟨79, "DU/2019/1818"⟩, ⟨91, "DU/2003/2255"⟩, ⟨117, "DU/1964/296"⟩, ⟨117, "DU/2024/858"⟩, ⟨117, "DU/2025/1302"⟩, ⟨118, "DU/1966/151"⟩, ⟨119, "DU/2024/858"⟩, ⟨119, "DU/2025/1302"⟩, ⟨120, "DU/2024/858"⟩, ⟨121, "DU/1991/350"⟩, ⟨122, "DU/2024/859"⟩, ⟨122, "DU/2025/1302"⟩, ⟨123, "DU/2024/859"⟩, ⟨123, "DU/2025/1302"⟩, ⟨124, "DU/2004/593"⟩, ⟨125, "DU/2018/9"⟩, ⟨134, "DU/2019/1622"⟩, ⟨134, "DU/2024/859"⟩, ⟨134, "DU/2025/1302"⟩, ⟨135, "DU/2022/1"⟩, ⟨136, "DU/2022/2243"⟩, ⟨153, "DU/2004/535"⟩, ⟨176, "DU/1964/296"⟩, ⟨176, "DU/2004/593"⟩, ⟨176, "DU/2022/1"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2025_1302
