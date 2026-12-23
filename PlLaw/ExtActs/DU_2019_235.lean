import PlLaw.Ext

/-! DU/2019/235: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2019_235
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1990/462" => .obowiazujacy
  | "DU/1994/415" => .uchylony
  | "DU/2002/1112" => .obowiazujacy
  | "DU/2003/717" => .obowiazujacy
  | "DU/2006/1410" => .obowiazujacy
  | "DU/2013/455" => .obowiazujacy
  | "DU/2016/1823" => .obowiazujacy
  | "DU/2017/2195" => .uchylony
  | "DU/2018/1183" => .uchylony
  | "DU/2018/1310" => .uchylony
  | "DU/2018/1616" => .obowiazujacy
  | "DU/2018/1629" => .obowiazujacy
  | "DU/2018/1637" => .obowiazujacy
  | "DU/2018/1945" => .uchylony
  | "DU/2019/125" => .obowiazujacy
  | "DU/2019/147" => .uchylony
  | "DU/2019/60" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2018/1629"⟩, ⟨0, "DU/2018/1637"⟩, ⟨0, "DU/2002/1112"⟩, ⟨9, "DU/2003/717"⟩, ⟨324, "DU/2019/125"⟩, ⟨324, "DU/1990/462"⟩, ⟨325, "DU/2019/60"⟩, ⟨325, "DU/2003/717"⟩, ⟨330, "DU/2006/1410"⟩, ⟨331, "DU/2018/1616"⟩, ⟨331, "DU/2018/1629"⟩, ⟨331, "DU/2013/455"⟩, ⟨344, "DU/2016/1823"⟩, ⟨345, "DU/2016/1823"⟩, ⟨346, "DU/2016/1823"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2018/1183"⟩, ⟨9, "DU/1994/415"⟩, ⟨324, "DU/2019/147"⟩, ⟨325, "DU/2018/1945"⟩, ⟨330, "DU/2017/2195"⟩, ⟨331, "DU/2018/1310"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2019_235
