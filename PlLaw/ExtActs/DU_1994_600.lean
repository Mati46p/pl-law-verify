import PlLaw.Ext

/-! DU/1994/600: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1994_600
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1990/298" => .uchylony
  | "DU/1991/350" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1993/211" => .obowiazujacy
  | "DU/1994/600" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2017/59" => .obowiazujacy
  | "DU/2018/1162" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2022/1233" => .uchylony
  | "DU/2022/1710" => .uchylony
  | "DU/2022/1812" => .obowiazujacy
  | "DU/2022/1933" => .obowiazujacy
  | "DU/2022/2185" => .obowiazujacy
  | "DU/2022/2587" => .uchylony
  | "DU/2022/2647" => .uchylony
  | "DU/2023/1088" => .obowiazujacy
  | "DU/2023/1234" => .obowiazujacy
  | "DU/2023/221" => .uchylony
  | "DU/2023/344" => .uchylony
  | "DU/2023/412" => .obowiazujacy
  | "DU/2023/641" => .obowiazujacy
  | "DU/2023/74" => .uchylony
  | "DU/2023/742" => .uchylony
  | "DU/2023/775" => .uchylony
  | "DU/2023/803" => .obowiazujacy
  | "DU/2023/825" => .obowiazujacy
  | "DU/2023/900" => .uchylony
  | "DU/2023/91" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2023/825"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/1994/600"⟩, ⟨1, "DU/2023/825"⟩, ⟨51, "DU/2018/1162"⟩, ⟨63, "DU/2018/1162"⟩, ⟨72, "DU/2017/59"⟩, ⟨73, "DU/2023/1088"⟩, ⟨73, "DU/2023/1234"⟩, ⟨73, "DU/2018/1668"⟩, ⟨76, "DU/1997/741"⟩, ⟨78, "DU/2022/1812"⟩, ⟨78, "DU/2022/1933"⟩, ⟨78, "DU/2022/2185"⟩, ⟨78, "DU/2023/412"⟩, ⟨78, "DU/2023/825"⟩, ⟨78, "DU/2019/2019"⟩, ⟨80, "DU/1993/211"⟩, ⟨109, "DU/1991/350"⟩, ⟨109, "DU/1992/86"⟩, ⟨110, "DU/1991/350"⟩, ⟨129, "DU/2023/803"⟩, ⟨129, "DU/1960/168"⟩, ⟨132, "DU/2023/641"⟩, ⟨132, "DU/2023/803"⟩, ⟨132, "DU/2018/646"⟩, ⟨147, "DU/1991/350"⟩, ⟨159, "DU/2018/1162"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2023/91"⟩, ⟨51, "DU/2023/74"⟩, ⟨63, "DU/2022/2587"⟩, ⟨72, "DU/2023/900"⟩, ⟨73, "DU/2023/742"⟩, ⟨76, "DU/2023/344"⟩, ⟨78, "DU/2022/1710"⟩, ⟨80, "DU/2022/1233"⟩, ⟨109, "DU/2022/2647"⟩, ⟨129, "DU/2023/775"⟩, ⟨132, "DU/2023/221"⟩, ⟨163, "DU/1990/298"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1994_600
