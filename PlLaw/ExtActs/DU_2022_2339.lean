import PlLaw.Ext

/-! DU/2022/2339: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2022_2339
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/2006/1119" => .obowiazujacy
  | "DU/2011/1175" => .obowiazujacy
  | "DU/2011/715" => .obowiazujacy
  | "DU/2012/855" => .obowiazujacy
  | "DU/2014/1585" => .obowiazujacy
  | "DU/2017/819" => .obowiazujacy
  | "DU/2021/1805" => .uchylony
  | "DU/2022/1138" => .uchylony
  | "DU/2022/1358" => .obowiazujacy
  | "DU/2022/1360" => .uchylony
  | "DU/2022/1488" => .obowiazujacy
  | "DU/2022/158" => .uchylony
  | "DU/2022/1692" => .obowiazujacy
  | "DU/2022/1726" => .obowiazujacy
  | "DU/2022/1855" => .obowiazujacy
  | "DU/2022/1933" => .obowiazujacy
  | "DU/2022/2185" => .obowiazujacy
  | "DU/2022/2245" => .uchylony
  | "DU/2022/2324" => .uchylony
  | "DU/2022/2337" => .obowiazujacy
  | "DU/2022/246" => .uchylony
  | "DU/2022/660" => .uchylony
  | "DU/2022/872" => .obowiazujacy
  | "DU/2022/924" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2022/2337"⟩, ⟨0, "DU/1964/93"⟩, ⟨3, "DU/1964/296"⟩, ⟨8, "DU/2022/1726"⟩, ⟨8, "DU/2022/1855"⟩, ⟨8, "DU/1997/553"⟩, ⟨9, "DU/1997/939"⟩, ⟨13, "DU/2022/872"⟩, ⟨13, "DU/2022/1488"⟩, ⟨13, "DU/2022/1692"⟩, ⟨13, "DU/2022/2185"⟩, ⟨13, "DU/2006/1119"⟩, ⟨15, "DU/2011/1175"⟩, ⟨16, "DU/2022/1358"⟩, ⟨16, "DU/2022/1488"⟩, ⟨16, "DU/2022/1933"⟩, ⟨16, "DU/2012/855"⟩, ⟨17, "DU/2011/715"⟩, ⟨43, "DU/2014/1585"⟩, ⟨44, "DU/2017/819"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2022/1360"⟩, ⟨3, "DU/2021/1805"⟩, ⟨8, "DU/2022/1138"⟩, ⟨9, "DU/2022/2324"⟩, ⟨13, "DU/2022/660"⟩, ⟨16, "DU/2022/924"⟩, ⟨17, "DU/2022/246"⟩, ⟨43, "DU/2022/158"⟩, ⟨44, "DU/2022/2245"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2022_2339
