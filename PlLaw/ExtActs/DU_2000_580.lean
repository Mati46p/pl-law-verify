import PlLaw.Ext

/-! DU/2000/580: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2000_580
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1971/114" => .obowiazujacy
  | "DU/1990/179" => .obowiazujacy
  | "DU/1991/425" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/769" => .obowiazujacy
  | "DU/1999/930" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2002/1661" => .obowiazujacy
  | "DU/2016/862" => .obowiazujacy
  | "DU/2018/1560" => .obowiazujacy
  | "DU/2022/1700" => .obowiazujacy
  | "DU/2025/1235" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨8, "DU/2022/1700"⟩, ⟨13, "DU/2002/1661"⟩, ⟨43, "DU/2016/862"⟩, ⟨75, "DU/2025/1235"⟩, ⟨76, "DU/2018/1560"⟩, ⟨101, "DU/1960/168"⟩, ⟨129, "DU/2016/862"⟩, ⟨130, "DU/2016/862"⟩, ⟨138, "DU/1990/179"⟩, ⟨167, "DU/1999/930"⟩, ⟨167, "DU/1971/114"⟩, ⟨174, "DU/2022/1700"⟩, ⟨176, "DU/2022/1700"⟩, ⟨196, "DU/2016/862"⟩, ⟨197, "DU/2016/862"⟩, ⟨198, "DU/2016/862"⟩, ⟨200, "DU/2002/1661"⟩, ⟨215, "DU/1990/179"⟩, ⟨217, "DU/1990/179"⟩, ⟨219, "DU/1999/930"⟩, ⟨220, "DU/2022/1700"⟩, ⟨222, "DU/2002/1661"⟩, ⟨235, "DU/2022/1700"⟩, ⟨236, "DU/2022/1700"⟩, ⟨237, "DU/2022/1700"⟩, ⟨241, "DU/1999/930"⟩, ⟨242, "DU/1999/930"⟩, ⟨311, "DU/1997/769"⟩, ⟨314, "DU/1997/769"⟩, ⟨314, "DU/1997/553"⟩, ⟨314, "DU/2000/1037"⟩, ⟨331, "DU/2000/1037"⟩, ⟨351, "DU/1960/168"⟩, ⟨354, "DU/1991/425"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2000_580
