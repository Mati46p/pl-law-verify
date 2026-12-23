import PlLaw.Ext

/-! DU/1993/646: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1993_646
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1980/111" => .uchylony
  | "DU/1982/289" => .uchylony
  | "DU/1985/50" => .uchylony
  | "DU/1987/18" => .uchylony
  | "DU/1987/180" => .obowiazujacy
  | "DU/1988/112" => .uchylony
  | "DU/1988/132" => .obowiazujacy
  | "DU/1988/324" => .uchylony
  | "DU/1989/21" => .uchylony
  | "DU/1990/149" => .uchylony
  | "DU/1990/198" => .obowiazujacy
  | "DU/1990/504" => .uchylony
  | "DU/1990/88" => .uchylony
  | "DU/1991/128" => .uchylony
  | "DU/1991/179" => .obowiazujacy
  | "DU/1991/253" => .uchylony
  | "DU/1991/321" => .uchylony
  | "DU/1991/350" => .obowiazujacy
  | "DU/1991/421" => .uchylony
  | "DU/1991/442" => .uchylony
  | "DU/1991/452" => .uchylony
  | "DU/1991/457" => .uchylony
  | "DU/1991/460" => .uchylony
  | "DU/1991/480" => .uchylony
  | "DU/1992/341" => .uchylony
  | "DU/1992/359" => .uchylony
  | "DU/1992/86" => .obowiazujacy
  | "DU/1993/127" => .obowiazujacy
  | "DU/1993/212" => .obowiazujacy
  | "DU/1993/29" => .obowiazujacy
  | "DU/1993/416" => .uchylony
  | "DU/1993/482" => .uchylony
  | "DU/1993/486" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨1, "DU/1991/350"⟩, ⟨76, "DU/1992/86"⟩, ⟨91, "DU/1991/350"⟩, ⟨107, "DU/1990/198"⟩, ⟨107, "DU/1991/179"⟩, ⟨107, "DU/1993/127"⟩, ⟨107, "DU/1993/212"⟩, ⟨114, "DU/1993/29"⟩, ⟨114, "DU/1993/127"⟩, ⟨117, "DU/1987/180"⟩, ⟨117, "DU/1988/132"⟩, ⟨117, "DU/1993/127"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨1, "DU/1993/416"⟩, ⟨76, "DU/1993/482"⟩, ⟨91, "DU/1991/253"⟩, ⟨91, "DU/1991/480"⟩, ⟨94, "DU/1993/486"⟩, ⟨94, "DU/1980/111"⟩, ⟨107, "DU/1988/324"⟩, ⟨107, "DU/1990/149"⟩, ⟨107, "DU/1990/504"⟩, ⟨107, "DU/1991/128"⟩, ⟨107, "DU/1991/321"⟩, ⟨107, "DU/1991/452"⟩, ⟨107, "DU/1991/457"⟩, ⟨107, "DU/1991/460"⟩, ⟨114, "DU/1992/359"⟩, ⟨114, "DU/1989/21"⟩, ⟨117, "DU/1982/289"⟩, ⟨117, "DU/1985/50"⟩, ⟨117, "DU/1987/18"⟩, ⟨117, "DU/1988/112"⟩, ⟨117, "DU/1990/88"⟩, ⟨117, "DU/1991/421"⟩, ⟨117, "DU/1991/442"⟩, ⟨117, "DU/1992/341"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1993_646
