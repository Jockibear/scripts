from demoparser2 import DemoParser

username = "kinaj" # check if username exists
demofile = "C:\\Users\\janik\\Desktop\\cs2-analyzer\\match730_003846929205468070049_1822594354_272.dem" #check if file exists

parser = DemoParser(demofile)
events_df = parser.parse_event("player_death", player=["X", "Y"], other=["total_rounds_played"])
death_events = events_df.loc[events_df['user_name'] == username]
tick_df = parser.parse_ticks(wanted_props= ["X", "Y", "Z"])
print(tick_df)