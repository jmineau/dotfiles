# SLURM listings with the columns worth reading, for the University of Utah
# CHPC clusters (they work on any SLURM cluster).
#   si   partitions: nodes (allocated/idle/other/total), cores, memory, time limit, features
#   si2  the same by node state
#   sq   the queue: job, state, user, QOS, account, partition, priority, time left, nodes
alias si="sinfo -o \"%20P %5D %14F %8z %10m %10d %11l %32f %N\""
alias si2="sinfo -o \"%20P %5D %6t %8z %10m %10d %11l %32f %N\""
alias sq="squeue -o \"%8i %12j %4t %10u %20q %20a %10g %20P %10Q %5D %11l %11L %R\""
