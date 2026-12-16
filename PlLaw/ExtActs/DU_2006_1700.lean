import PlLaw.Ext

/-! DU/2006/1700: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2006_1700
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/351" => .obowiazujacy
  | "DU/2000/1321" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2002/1360" => .obowiazujacy
  | "DU/2003/789" => .obowiazujacy
  | "DU/2004/881" => .obowiazujacy
  | "DU/2006/1700" => .obowiazujacy
  | "DU/2010/1228" => .obowiazujacy
  | "DU/2011/1367" => .obowiazujacy
  | "DU/2017/32" => .obowiazujacy
  | "DU/2018/114" => .uchylony
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2019/742" => .uchylony
  | "DU/2019/955" => .uchylony
  | "DU/2021/1213" => .obowiazujacy
  | "DU/2021/1344" => .uchylony
  | "DU/2021/1984" => .uchylony
  | "DU/2021/2052" => .obowiazujacy
  | "DU/2021/2269" => .obowiazujacy
  | "DU/2021/2490" => .obowiazujacy
  | "DU/2021/272" => .uchylony
  | "DU/2021/756" => .uchylony
  | "DU/2021/869" => .uchylony
  | "DU/2022/209" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2021/2052"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2006/1700"⟩, ⟨1, "DU/2021/2052"⟩, ⟨13, "DU/2021/2490"⟩, ⟨13, "DU/1991/351"⟩, ⟨14, "DU/2010/1228"⟩, ⟨15, "DU/2021/2269"⟩, ⟨15, "DU/2000/1321"⟩, ⟨16, "DU/2002/1360"⟩, ⟨17, "DU/2022/209"⟩, ⟨17, "DU/2011/1367"⟩, ⟨18, "DU/2003/789"⟩, ⟨19, "DU/2021/1213"⟩, ⟨19, "DU/2004/881"⟩, ⟨20, "DU/2017/32"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2018/114"⟩, ⟨13, "DU/2021/869"⟩, ⟨14, "DU/2019/742"⟩, ⟨15, "DU/2021/272"⟩, ⟨16, "DU/2021/1344"⟩, ⟨17, "DU/2021/756"⟩, ⟨18, "DU/2021/1984"⟩, ⟨20, "DU/2019/955"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2006_1700
