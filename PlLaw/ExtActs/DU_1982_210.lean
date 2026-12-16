import PlLaw.Ext

/-! DU/1982/210: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1982_210
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1961/61" => .uchylony
  | "DU/1964/93" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1982/80" => .obowiazujacy
  | "DU/1983/173" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/1998/1064" => .uchylony
  | "DU/2000/983" => .obowiazujacy
  | "DU/2001/27" => .obowiazujacy
  | "DU/2002/2058" => .obowiazujacy
  | "DU/2003/2221" => .obowiazujacy
  | "DU/2005/1024" => .obowiazujacy
  | "DU/2008/1570" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2016/996" => .obowiazujacy
  | "DU/2018/723" => .obowiazujacy
  | "DU/2020/2320" => .obowiazujacy
  | "DU/2022/872" => .obowiazujacy
  | "DU/2025/1556" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨21, "DU/2000/983"⟩, ⟨22, "DU/2003/2221"⟩, ⟨50, "DU/2020/2320"⟩, ⟨51, "DU/2018/723"⟩, ⟨51, "DU/1964/93"⟩, ⟨65, "DU/2001/27"⟩, ⟨69, "DU/2020/2320"⟩, ⟨95, "DU/2020/2320"⟩, ⟨106, "DU/1964/93"⟩, ⟨156, "DU/2008/1570"⟩, ⟨214, "DU/2001/27"⟩, ⟨216, "DU/1974/141"⟩, ⟨250, "DU/1974/141"⟩, ⟨269, "DU/2001/27"⟩, ⟨317, "DU/1997/939"⟩, ⟨333, "DU/1960/168"⟩, ⟨355, "DU/1983/173"⟩, ⟨453, "DU/2016/996"⟩, ⟨502, "DU/1964/93"⟩, ⟨512, "DU/1982/80"⟩, ⟨567, "DU/1964/93"⟩, ⟨571, "DU/1964/93"⟩, ⟨595, "DU/1974/141"⟩, ⟨603, "DU/1974/141"⟩, ⟨607, "DU/1974/141"⟩, ⟨625, "DU/1974/141"⟩, ⟨639, "DU/1974/141"⟩, ⟨643, "DU/1974/141"⟩, ⟨705, "DU/2009/1240"⟩, ⟨783, "DU/2002/2058"⟩, ⟨784, "DU/2022/872"⟩, ⟨785, "DU/2025/1556"⟩, ⟨786, "DU/1997/943"⟩, ⟨787, "DU/2005/1024"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨780, "DU/1961/61"⟩, ⟨788, "DU/1998/1064"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1982_210
