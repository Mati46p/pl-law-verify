import PlLaw.Ext

/-! DU/2018/2529: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2018_2529
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1933/311" => .obowiazujacy
  | "DU/1959/62" => .obowiazujacy
  | "DU/1960/168" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1995/654" => .obowiazujacy
  | "DU/1996/32" => .obowiazujacy
  | "DU/1998/1016" => .obowiazujacy
  | "DU/2001/734" => .obowiazujacy
  | "DU/2004/593" => .obowiazujacy
  | "DU/2016/1779" => .uchylony
  | "DU/2017/180" => .uchylony
  | "DU/2017/912" => .uchylony
  | "DU/2018/1020" => .uchylony
  | "DU/2018/1508" => .uchylony
  | "DU/2018/1509" => .uchylony
  | "DU/2018/1540" => .obowiazujacy
  | "DU/2018/1669" => .obowiazujacy
  | "DU/2018/1693" => .obowiazujacy
  | "DU/2018/2032" => .uchylony
  | "DU/2018/2096" => .uchylony
  | "DU/2018/2192" => .obowiazujacy
  | "DU/2018/2245" => .obowiazujacy
  | "DU/2018/2337" => .obowiazujacy
  | "DU/2018/2354" => .obowiazujacy
  | "DU/2018/756" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨5, "DU/2018/2337"⟩, ⟨5, "DU/1933/311"⟩, ⟨6, "DU/2018/1669"⟩, ⟨6, "DU/1959/62"⟩, ⟨17, "DU/1933/311"⟩, ⟨87, "DU/1960/168"⟩, ⟨89, "DU/1991/350"⟩, ⟨90, "DU/2018/1540"⟩, ⟨90, "DU/1995/654"⟩, ⟨91, "DU/1996/32"⟩, ⟨92, "DU/1998/1016"⟩, ⟨93, "DU/2018/756"⟩, ⟨93, "DU/2018/1540"⟩, ⟨93, "DU/2001/734"⟩, ⟨94, "DU/2018/1693"⟩, ⟨94, "DU/2018/2192"⟩, ⟨94, "DU/2018/2245"⟩, ⟨94, "DU/2018/2354"⟩, ⟨94, "DU/2004/593"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨6, "DU/2017/912"⟩, ⟨87, "DU/2018/2096"⟩, ⟨89, "DU/2018/1509"⟩, ⟨90, "DU/2018/1020"⟩, ⟨91, "DU/2016/1779"⟩, ⟨92, "DU/2018/2032"⟩, ⟨93, "DU/2017/180"⟩, ⟨94, "DU/2018/1508"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2018_2529
