import PlLaw.Ext

/-! DU/2016/1605: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2016_1605
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1997/724" => .obowiazujacy
  | "DU/2004/625" => .obowiazujacy
  | "DU/2004/76" => .obowiazujacy
  | "DU/2004/872" => .uchylony
  | "DU/2006/127" => .obowiazujacy
  | "DU/2008/1505" => .obowiazujacy
  | "DU/2013/856" => .uchylony
  | "DU/2014/1502" => .uchylony
  | "DU/2014/1539" => .uchylony
  | "DU/2014/1577" => .uchylony
  | "DU/2014/1794" => .obowiazujacy
  | "DU/2015/1172" => .uchylony
  | "DU/2015/1419" => .obowiazujacy
  | "DU/2015/1893" => .obowiazujacy
  | "DU/2015/266" => .obowiazujacy
  | "DU/2015/470" => .obowiazujacy
  | "DU/2015/807" => .uchylony
  | "DU/2016/1345" => .uchylony
  | "DU/2016/588" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2014/1794"⟩, ⟨0, "DU/2015/266"⟩, ⟨0, "DU/1997/724"⟩, ⟨4, "DU/2015/1419"⟩, ⟨4, "DU/2004/76"⟩, ⟨7, "DU/2015/266"⟩, ⟨7, "DU/2015/470"⟩, ⟨7, "DU/2004/625"⟩, ⟨31, "DU/2015/1893"⟩, ⟨63, "DU/2015/1893"⟩, ⟨63, "DU/2006/127"⟩, ⟨68, "DU/2008/1505"⟩, ⟨76, "DU/2015/470"⟩, ⟨95, "DU/1974/141"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2013/856"⟩, ⟨4, "DU/2015/807"⟩, ⟨7, "DU/2014/1539"⟩, ⟨31, "DU/2015/1172"⟩, ⟨31, "DU/2016/588"⟩, ⟨31, "DU/2004/872"⟩, ⟨63, "DU/2014/1577"⟩, ⟨68, "DU/2016/1345"⟩, ⟨95, "DU/2014/1502"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2016_1605
