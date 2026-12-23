import PlLaw.Ext

/-! DU/2016/64: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2016_64
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1989/104" => .obowiazujacy
  | "DU/1989/195" => .obowiazujacy
  | "DU/1989/92" => .obowiazujacy
  | "DU/1991/235" => .obowiazujacy
  | "DU/1991/425" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/2000/1158" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2005/759" => .obowiazujacy
  | "DU/2010/618" => .obowiazujacy
  | "DU/2010/619" => .obowiazujacy
  | "DU/2010/857" => .obowiazujacy
  | "DU/2011/1092" => .obowiazujacy
  | "DU/2015/1240" => .obowiazujacy
  | "DU/2017/59" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2018/649" => .obowiazujacy
  | "DU/2019/534" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨16, "DU/2018/1668"⟩, ⟨16, "DU/1991/425"⟩, ⟨24, "DU/2017/59"⟩, ⟨24, "DU/2018/1668"⟩, ⟨24, "DU/2010/619"⟩, ⟨24, "DU/2010/618"⟩, ⟨24, "DU/2019/534"⟩, ⟨25, "DU/2018/1668"⟩, ⟨27, "DU/1989/92"⟩, ⟨32, "DU/1997/943"⟩, ⟨37, "DU/2000/1158"⟩, ⟨43, "DU/2005/565"⟩, ⟨124, "DU/1991/425"⟩, ⟨125, "DU/1991/425"⟩, ⟨126, "DU/1991/425"⟩, ⟨126, "DU/2017/59"⟩, ⟨128, "DU/1989/92"⟩, ⟨128, "DU/2017/59"⟩, ⟨130, "DU/1991/425"⟩, ⟨131, "DU/1991/425"⟩, ⟨133, "DU/1991/425"⟩, ⟨134, "DU/1991/425"⟩, ⟨134, "DU/2017/59"⟩, ⟨135, "DU/2017/59"⟩, ⟨137, "DU/1991/425"⟩, ⟨137, "DU/2017/59"⟩, ⟨149, "DU/2017/59"⟩, ⟨171, "DU/2017/59"⟩, ⟨173, "DU/2018/1668"⟩, ⟨182, "DU/2018/649"⟩, ⟨202, "DU/2017/59"⟩, ⟨213, "DU/2005/565"⟩, ⟨215, "DU/1991/235"⟩, ⟨215, "DU/1989/195"⟩, ⟨215, "DU/1989/104"⟩, ⟨215, "DU/2010/857"⟩, ⟨215, "DU/2000/1158"⟩, ⟨240, "DU/2017/59"⟩, ⟨251, "DU/2005/565"⟩, ⟨255, "DU/2005/565"⟩, ⟨289, "DU/1960/168"⟩, ⟨290, "DU/2018/1668"⟩, ⟨366, "DU/1960/168"⟩, ⟨402, "DU/2018/1668"⟩, ⟨402, "DU/2019/534"⟩, ⟨423, "DU/2018/649"⟩, ⟨435, "DU/2005/565"⟩, ⟨449, "DU/1960/168"⟩, ⟨455, "DU/2017/59"⟩, ⟨503, "DU/2017/59"⟩, ⟨504, "DU/2017/59"⟩, ⟨528, "DU/2018/649"⟩, ⟨543, "DU/2005/565"⟩, ⟨556, "DU/1960/168"⟩, ⟨584, "DU/1964/93"⟩, ⟨608, "DU/2017/59"⟩, ⟨653, "DU/2011/1092"⟩, ⟨714, "DU/2018/646"⟩, ⟨725, "DU/1960/168"⟩, ⟨775, "DU/2017/59"⟩, ⟨781, "DU/2018/1668"⟩, ⟨781, "DU/2019/534"⟩, ⟨791, "DU/2018/1668"⟩, ⟨791, "DU/2019/534"⟩, ⟨829, "DU/2015/1240"⟩, ⟨830, "DU/2015/1240"⟩, ⟨836, "DU/2005/759"⟩, ⟨879, "DU/1989/92"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2016_64
