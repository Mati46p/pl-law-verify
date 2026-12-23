import PlLaw.Ext

/-! DU/2021/1655: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2021_1655
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1936/282" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1971/114" => .obowiazujacy
  | "DU/1993/211" => .obowiazujacy
  | "DU/2005/1398" => .obowiazujacy
  | "DU/2005/67" => .obowiazujacy
  | "DU/2006/824" => .obowiazujacy
  | "DU/2011/715" => .obowiazujacy
  | "DU/2011/735" => .obowiazujacy
  | "DU/2016/160" => .uchylony
  | "DU/2019/1083" => .uchylony
  | "DU/2020/1575" => .uchylony
  | "DU/2020/1578" => .obowiazujacy
  | "DU/2020/1913" => .uchylony
  | "DU/2020/2186" => .obowiazujacy
  | "DU/2020/2320" => .obowiazujacy
  | "DU/2020/755" => .uchylony
  | "DU/2020/807" => .obowiazujacy
  | "DU/2020/956" => .obowiazujacy
  | "DU/2021/1023" => .obowiazujacy
  | "DU/2021/1080" => .obowiazujacy
  | "DU/2021/1090" => .obowiazujacy
  | "DU/2021/11" => .obowiazujacy
  | "DU/2021/1177" => .obowiazujacy
  | "DU/2021/281" => .uchylony
  | "DU/2021/720" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2020/1578"⟩, ⟨0, "DU/2020/2320"⟩, ⟨0, "DU/2021/11"⟩, ⟨0, "DU/2021/1090"⟩, ⟨0, "DU/2021/1177"⟩, ⟨0, "DU/1964/296"⟩, ⟨9, "DU/1936/282"⟩, ⟨12, "DU/2021/720"⟩, ⟨12, "DU/2021/1023"⟩, ⟨12, "DU/1971/114"⟩, ⟨16, "DU/1993/211"⟩, ⟨17, "DU/2005/67"⟩, ⟨17, "DU/2006/824"⟩, ⟨17, "DU/2011/735"⟩, ⟨18, "DU/2020/807"⟩, ⟨18, "DU/2020/956"⟩, ⟨18, "DU/2020/2186"⟩, ⟨18, "DU/2021/1080"⟩, ⟨18, "DU/2021/1557"⟩, ⟨18, "DU/2005/1398"⟩, ⟨19, "DU/2020/2320"⟩, ⟨19, "DU/2011/715"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2020/1575"⟩, ⟨9, "DU/2016/160"⟩, ⟨12, "DU/2021/281"⟩, ⟨16, "DU/2020/1913"⟩, ⟨18, "DU/2020/755"⟩, ⟨19, "DU/2019/1083"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2021_1655
