import PlLaw.Ext

/-! DU/1987/181: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1987_181
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1972/164" => .uchylony
  | "DU/1972/272" => .uchylony
  | "DU/1975/56" => .uchylony
  | "DU/1979/7" => .uchylony
  | "DU/1981/122" => .obowiazujacy
  | "DU/1981/123" => .obowiazujacy
  | "DU/1982/210" => .obowiazujacy
  | "DU/1982/289" => .uchylony
  | "DU/1982/51" => .uchylony
  | "DU/1982/54" => .uchylony
  | "DU/1982/56" => .uchylony
  | "DU/1982/59" => .uchylony
  | "DU/1983/165" => .uchylony
  | "DU/1983/176" => .uchylony
  | "DU/1983/185" => .uchylony
  | "DU/1983/286" => .uchylony
  | "DU/1983/318" => .uchylony
  | "DU/1983/40" => .uchylony
  | "DU/1984/100" => .uchylony
  | "DU/1984/177" => .uchylony
  | "DU/1984/24" => .obowiazujacy
  | "DU/1984/242" => .uchylony
  | "DU/1984/25" => .uchylony
  | "DU/1984/275" => .uchylony
  | "DU/1984/283" => .uchylony
  | "DU/1984/290" => .uchylony
  | "DU/1985/11" => .uchylony
  | "DU/1985/12" => .uchylony
  | "DU/1985/142" => .obowiazujacy
  | "DU/1985/286" => .uchylony
  | "DU/1985/296" => .uchylony
  | "DU/1985/297" => .uchylony
  | "DU/1985/60" => .obowiazujacy
  | "DU/1986/192" => .uchylony
  | "DU/1986/202" => .uchylony
  | "DU/1986/226" => .obowiazujacy
  | "DU/1986/227" => .uchylony
  | "DU/1986/44" => .uchylony
  | "DU/1986/72" => .obowiazujacy
  | "DU/1986/88" => .uchylony
  | "DU/1986/89" => .uchylony
  | "DU/1987/123" => .obowiazujacy
  | "DU/1987/126" => .uchylony
  | "DU/1987/181" => .obowiazujacy
  | "DU/1987/26" => .uchylony
  | "DU/1987/83" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1984/24"⟩, ⟨11, "DU/1987/123"⟩, ⟨19, "DU/1981/122"⟩, ⟨36, "DU/1981/123"⟩, ⟨51, "DU/1986/226"⟩, ⟨69, "DU/1982/210"⟩, ⟨100, "DU/1984/173"⟩, ⟨100, "DU/1985/60"⟩, ⟨118, "DU/1985/142"⟩, ⟨118, "DU/1986/72"⟩, ⟨125, "DU/1986/226"⟩, ⟨134, "DU/1981/122"⟩, ⟨134, "DU/1987/181"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1983/40"⟩, ⟨0, "DU/1985/12"⟩, ⟨0, "DU/1986/89"⟩, ⟨0, "DU/1972/164"⟩, ⟨11, "DU/1984/177"⟩, ⟨11, "DU/1972/272"⟩, ⟨12, "DU/1984/290"⟩, ⟨12, "DU/1975/56"⟩, ⟨18, "DU/1979/7"⟩, ⟨19, "DU/1982/289"⟩, ⟨19, "DU/1983/165"⟩, ⟨19, "DU/1983/176"⟩, ⟨19, "DU/1984/242"⟩, ⟨19, "DU/1984/275"⟩, ⟨36, "DU/1986/88"⟩, ⟨37, "DU/1987/26"⟩, ⟨37, "DU/1982/51"⟩, ⟨51, "DU/1986/44"⟩, ⟨51, "DU/1986/192"⟩, ⟨51, "DU/1982/54"⟩, ⟨55, "DU/1982/56"⟩, ⟨55, "DU/1983/318"⟩, ⟨63, "DU/1982/59"⟩, ⟨69, "DU/1983/176"⟩, ⟨69, "DU/1986/192"⟩, ⟨100, "DU/1983/185"⟩, ⟨100, "DU/1983/286"⟩, ⟨100, "DU/1984/100"⟩, ⟨100, "DU/1986/227"⟩, ⟨100, "DU/1987/83"⟩, ⟨103, "DU/1984/25"⟩, ⟨108, "DU/1984/283"⟩, ⟨108, "DU/1985/296"⟩, ⟨108, "DU/1986/202"⟩, ⟨115, "DU/1985/11"⟩, ⟨125, "DU/1985/297"⟩, ⟨125, "DU/1987/126"⟩, ⟨128, "DU/1986/88"⟩, ⟨133, "DU/1984/283"⟩, ⟨133, "DU/1985/286"⟩, ⟨133, "DU/1986/202"⟩, ⟨134, "DU/1982/289"⟩, ⟨134, "DU/1983/165"⟩, ⟨134, "DU/1983/176"⟩, ⟨134, "DU/1984/242"⟩, ⟨134, "DU/1984/275"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1987_181
