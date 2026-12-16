import PlLaw.Ext

/-! DU/2002/361: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2002_361
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/93" => .obowiazujacy
  | "DU/1990/95" => .obowiazujacy
  | "DU/1991/31" => .obowiazujacy
  | "DU/1994/195" => .uchylony
  | "DU/1997/43" => .obowiazujacy
  | "DU/1998/983" => .uchylony
  | "DU/2000/718" => .obowiazujacy
  | "DU/2002/361" => .obowiazujacy
  | "DU/2011/112" => .obowiazujacy
  | "DU/2015/1438" => .uchylony
  | "DU/2017/1523" => .uchylony
  | "DU/2017/827" => .uchylony
  | "DU/2018/1000" => .obowiazujacy
  | "DU/2018/130" => .obowiazujacy
  | "DU/2018/1349" => .obowiazujacy
  | "DU/2018/1432" => .obowiazujacy
  | "DU/2018/1445" => .uchylony
  | "DU/2018/1496" => .uchylony
  | "DU/2018/1588" => .obowiazujacy
  | "DU/2018/1669" => .obowiazujacy
  | "DU/2018/1693" => .obowiazujacy
  | "DU/2018/1722" => .obowiazujacy
  | "DU/2018/754" => .uchylony
  | "DU/2018/994" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2018/130"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2002/361"⟩, ⟨1, "DU/2018/130"⟩, ⟨22, "DU/2018/1000"⟩, ⟨22, "DU/2018/1349"⟩, ⟨22, "DU/2018/1432"⟩, ⟨22, "DU/1990/95"⟩, ⟨28, "DU/2018/1000"⟩, ⟨28, "DU/2018/1349"⟩, ⟨28, "DU/2011/112"⟩, ⟨70, "DU/2018/1588"⟩, ⟨70, "DU/2018/1669"⟩, ⟨70, "DU/2018/1693"⟩, ⟨70, "DU/2018/1722"⟩, ⟨70, "DU/1991/31"⟩, ⟨99, "DU/1964/93"⟩, ⟨113, "DU/2018/1693"⟩, ⟨113, "DU/1997/43"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2017/1523"⟩, ⟨0, "DU/2015/1438"⟩, ⟨22, "DU/2018/994"⟩, ⟨28, "DU/2018/754"⟩, ⟨70, "DU/2018/1445"⟩, ⟨79, "DU/1994/195"⟩, ⟨113, "DU/2017/827"⟩, ⟨113, "DU/2018/1496"⟩, ⟨127, "DU/1998/983"⟩, ⟨152, "DU/1994/195"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2002_361
