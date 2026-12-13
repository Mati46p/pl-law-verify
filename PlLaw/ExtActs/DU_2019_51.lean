import PlLaw.Ext

/-! DU/2019/51: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2019_51
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1994/414" => .obowiazujacy
  | "DU/2008/1459" => .obowiazujacy
  | "DU/2013/888" => .obowiazujacy
  | "DU/2016/1984" => .obowiazujacy
  | "DU/2016/831" => .obowiazujacy
  | "DU/2017/2161" => .obowiazujacy
  | "DU/2017/2312" => .obowiazujacy
  | "DU/2018/1202" => .uchylony
  | "DU/2018/1276" => .obowiazujacy
  | "DU/2018/138" => .obowiazujacy
  | "DU/2018/1479" => .obowiazujacy
  | "DU/2018/1496" => .uchylony
  | "DU/2018/150" => .uchylony
  | "DU/2018/1669" => .obowiazujacy
  | "DU/2018/2245" => .obowiazujacy
  | "DU/2018/650" => .obowiazujacy
  | "DU/2018/966" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2008/1459"⟩, ⟨14, "DU/2018/1276"⟩, ⟨14, "DU/2018/1669"⟩, ⟨14, "DU/2018/2245"⟩, ⟨14, "DU/1994/414"⟩, ⟨15, "DU/2018/650"⟩, ⟨15, "DU/2018/1479"⟩, ⟨15, "DU/2013/888"⟩, ⟨20, "DU/2016/831"⟩, ⟨20, "DU/2018/650"⟩, ⟨23, "DU/2016/1984"⟩, ⟨23, "DU/2017/2161"⟩, ⟨23, "DU/2017/2312"⟩, ⟨23, "DU/2018/138"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2018/966"⟩, ⟨14, "DU/2018/1202"⟩, ⟨14, "DU/2018/1496"⟩, ⟨15, "DU/2018/150"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2019_51
