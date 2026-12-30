Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8863E606A31F
	for <linuxppc-dev@archiver.kernel.org>; Wed, 30 Dec 2026 00:30:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=LbPUPKQP
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jzWF45mp1z2yY1;
	Wed, 30 Dec 2026 11:30:16 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::534"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798590616;
	cv=none; b=elvw7N6pLyqJDjvJXu457mIB+9rvBB2nzHyigvYN/VEvdQt7k/rCs7P2hJAm/BWBbR21FSb7WyKUspS3znprwxZqXL/kDl2SGi0CV//Sf3IRobSbYINHGdcd92WLB8oNFIwIMeLX3XWt2MQ55qwoNKXW3Shqhg3w4wvzryh+1Bk7D62Iln9C0BV3PwGOu6/+cr24OnmJfCdjDhPHVvG6YoNaPFe/ezO+QBicrk6yGQjFtoZmptT+0tdCMFiDlS1TZpN5dXbZCkFav4Ji5obbH15cl+ISH7oOTmLI4VZr7UQ8HUG4l7RKbCsIMGibKV6W9skle9bm+JqdC5gLK3fzfw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798590616; c=relaxed/relaxed;
	bh=MPDaI3sOksjTCPe2AOMsG1Ic7JcT5H7tbP35urQIQqc=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type; b=cqoOAAZbPaxe2UkK87e1qUxiXGzcFvqUS/akNelUG5Yz61SU+/lljXE5qvR0hq5wk9kHOBK87r2JjchRYoHSNK2qofqqStRKnx5XWs6DbpaYrx4+JGPMdoE5tWapy+jP8bYDleC1Y/xFGq4PtdIjsvtXlBonW8ZilZztPq1OSaRsdW6B4EpRwOfhkqyehvIRQjI1VKoOcCsNwlkgEOTFbOZRWx++OvW126SXLxBSJYNRDmE35ulBwb2fMtQo3wYJHihBRQDqt3u0G0C5WuiXrRIm0+okrUk7PVNqLHdjU5r5m8RKfwuWFp88L1Fj30bh2X5VZ02BzDg5e7M06oecHw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=tle.id.au; dkim=pass (2048-bit key; unprotected) header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=LbPUPKQP; dkim-atps=neutral; spf=none (client-ip=2607:f8b0:4864:20::534; helo=mail-pg1-x534.google.com; envelope-from=8@tle.id.au; receiver=lists.ozlabs.org) smtp.mailfrom=tle.id.au
Authentication-Results: lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=tle.id.au
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=LbPUPKQP;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=none (no SPF record) smtp.mailfrom=tle.id.au (client-ip=2607:f8b0:4864:20::534; helo=mail-pg1-x534.google.com; envelope-from=8@tle.id.au; receiver=lists.ozlabs.org)
Received: from mail-pg1-x534.google.com (mail-pg1-x534.google.com [IPv6:2607:f8b0:4864:20::534])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jzWF32wv2z2ySg
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 30 Dec 2026 11:30:14 +1100 (AEDT)
Received: by mail-pg1-x534.google.com with SMTP id 41be03b00d2f7-ce1a6b24b52so3579596a12.3
        for <linuxppc-dev@lists.ozlabs.org>; Tue, 29 Dec 2026 16:30:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tle.id.au; s=google; t=1798590611; x=1799195411; darn=lists.ozlabs.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MPDaI3sOksjTCPe2AOMsG1Ic7JcT5H7tbP35urQIQqc=;
        b=LbPUPKQPtqQwWK9xRzxeMMQ+ciWCqcNrEpc0n6ZYcubQ+tR5lyXG0wdQaMA8gzDrJQ
         vZ4zQKpyE7eRBI2YWz+fcbRzyTBV7olu5Uj5y9oARft0vvJwbeK9H0domLI6BmcG7YcT
         mCO8EZBvzod92x7O3Wt954JNuLuCvpZ4rSjHILESFmPc4yS7GV4nJunGGAwhZ6DiTx36
         SvYvAp6MUtAGKkyOQfvOVC8WbifiZRPaEYf4tFN8CIYtBshjVR66WKcxMerUM8KyQ9XQ
         Qbz4IRrEez5WLMAfRXsYUkWWLdERZ7KKXCtf1tv6l6moQdc5E90P3FGK7H0VgFH/jGgL
         N6YQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798590611; x=1799195411;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=MPDaI3sOksjTCPe2AOMsG1Ic7JcT5H7tbP35urQIQqc=;
        b=Fwsu/SxaC4JfTfXm1dJlhhD7FXRjyAxBJofI0uIgu0HTPJupYqD/Ln5yo6i6zzk8U6
         +RLGo6CNBx3D/j08ghdS75goosd7rUyH038z4RxFogqmNcvHzUzQA6ouT541Xu/y/ynJ
         vyWLUdBpDlKj/bXXtP7/kXQyUHQLLRLoc/UKNajCoRC7GjTk10XAAb+w8X+skxlaeo+X
         HcBwfpV5RtnGuUYrbDz7YYfnmjVwZi4ng1neKV/aT/c4jLGbsXOQSnbaeUswy+BQumTr
         mODNd8Uh48hRY5n6qgO/kXjVq2hZzD9FTr2F8/Y5OItpDQibEuVQM0dH8n3KbCeg2M0P
         8Ubw==
X-Forwarded-Encrypted: i=1; AL+hErEO9lor7/Q/0j1kHrOpjYjx2EH8ZCoQBOIdVWE3gEosGKH0Hxnz3WM7HNpfQ6xJNW6FxJAIXWxF0bse2LQ=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uHXrCRtlxvPy13LP+MXbgZFzj++2fAaDZCrWTJ3LOqDe/eis/5k
	BGtsvzAJHShSmwCHxNr3lOlCxis8XVHY7wz0KGrkdi8iFr9sKd+6I/m3nRgDzUXRpR4=
X-Gm-Gg: AZFdTZfoKcqEdkXxg85qItIwLCDF/xV16rppedK3XKemXB6M2i59VMKjZo/38JLG5Wd
	nDCA8M1yWa9IsLxqHBB/HgXqhX0FbCBalrtIIG2bK4YIVD+V8r0pHviX44O40HnATGcRDgNAeys
	rPxc+gl+/mSG4kIPda7UHHgaBeT3wpNkwBlUOHhmRjHa8PxbsbwT4pXkv0VRhmML1V1+50c7MF9
	jW13pNGaunVdF75R6XSIg6Rl3zwHCPfZ0OOw7FEnvCdDWcuZ4U4UmCDfjfWg0FfJqlQUE75kwV+
	EuLlOtc2tz937mkNaradVUeE/KCRDhEqS42SokSd34mMjIStKvhmMvxw+sXIYHuZhYEX4xnKuBc
	/jAX9SEdz83YoG8lditm/k7vBL+APjDgXnajnfAMjV7SAwfa3P88CH1OBBlbIvz3rbNBM7LelFp
	iyXAlnLN5LmCzQ1oayMjOAHf2BGTHIbbCykB+0T+V7H8wJyBGOGAJVVvv80ULwdy6A/edQB9mHk
	yRtfcowplZ2TO8Emf0/1OZeIfufWOGYiZ2ZBqLdRwajZHM48RW0iozt7q7jo5iEqH0YrFfyJHU4
	k+va2ZxO4pIIu+UlolqCKFCg6wZiVt0xN4cvDa7FAni779O2hdnuSlT6BkuyA5+QBezfHDu1LNU
	GYRtwKDDhCuQMtCAB8SfhYQmNdksYhUGJCQpAQkZoVkdm7FL77hm13/+ydDA61oWfY3ENY8k4V0
	Sgw2ErqDamZmWqYFBDWYTECrFZ/lV8YXLwMA==
X-Received: by 2002:a17:90b:4c10:b0:3bb:a235:2ca7 with SMTP id 98e67ed59e1d1-3bbbb2255a9mr17543514a91.22.1798590611353;
        Tue, 29 Dec 2026 16:30:11 -0800 (PST)
Received: from MacBookPro.lan (2403-4800-34cf-9200-18e5-e23-e751-bf5a.sta.dodo.net.au. [2403:4800:34cf:9200:18e5:e23:e751:bf5a])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3ba0f1dd4a6sm56370273a91.10.2026.12.29.16.30.07
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 29 Dec 2026 16:30:10 -0800 (PST)
From: =?UTF-8?q?Trung=20L=C3=AA?= <8@tle.id.au>
To: Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>
Cc: Nicholas Piggin <npiggin@gmail.com>,
	Christophe Leroy <chleroy@kernel.org>,
	Ritesh Harjani <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Aboorva Devarajan <aboorvad@linux.ibm.com>,
	linuxppc-dev@lists.ozlabs.org,
	=?UTF-8?q?Trung=20L=C3=AA?= <8@tle.id.au>,
	stable@vger.kernel.org
Subject: [PATCH] powerpc/kexec: Have current be init_task while the segments are copied
Date: Wed, 30 Dec 2026 11:30:02 +1100
Message-ID: <20261230003002.61960-1-8@tle.id.au>
X-Mailer: git-send-email 2.50.1
X-Mailing-List: linuxppc-dev@lists.ozlabs.org
List-Id: <linuxppc-dev.lists.ozlabs.org>
List-Help: <mailto:linuxppc-dev+help@lists.ozlabs.org>
List-Owner: <mailto:linuxppc-dev+owner@lists.ozlabs.org>
List-Post: <mailto:linuxppc-dev@lists.ozlabs.org>
List-Archive: <https://lore.kernel.org/linuxppc-dev/>,
  <https://lists.ozlabs.org/pipermail/linuxppc-dev/>
List-Subscribe: <mailto:linuxppc-dev+subscribe@lists.ozlabs.org>,
  <mailto:linuxppc-dev+subscribe-digest@lists.ozlabs.org>,
  <mailto:linuxppc-dev+subscribe-nomail@lists.ozlabs.org>
Precedence: list
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

default_machine_kexec() sets the preempt count of the current task to
HARDIRQ_OFFSET before the segments are copied to where they go. The
copy is done with copy_page(), which uses VMX on CPUs that have
CPU_FTR_VMX_COPY, and the count is what stops that: enter_vmx_ops()
returns early when in_interrupt(). That is from commit 79c66ce8f644
("powerpc/kexec: Fix kexec when using VMX optimised memcpy").

Since commit ed1cd6deb013 ("powerpc: Activate
CONFIG_THREAD_INFO_IN_TASK") the count is in the task struct of the
task that asked for the reboot, where before it was in the thread info
of the static kexec_stack. That task struct is memory like any other
outside the kernel image, and a segment may go on top of it. The
comment above the two lines already warns of it:

	XXX: the task struct will likely be invalid once we do the copy!

When the copy has replaced the count with something that has no
interrupt bits, enter_vmx_ops() goes on: where preemption is counted
it changes the count, which is now a word of the segment, and then it
calls enable_kernel_altivec(). That
reads current->thread.regs, also from what the segment has put there,
and if it is not NULL loads regs->msr through it. If the word there
has MSR_VEC set, the vector registers are saved into the task struct,
which is part of the segment, and the bit is cleared through the
pointer.

On PowerNV the copy runs in real mode, and a load from an address that
is not memory is a machine check. This was seen on a Raptor Blackbird
(POWER9, 160 GB), where Petitboot's kernel loads the operating
system's kernel with kexec. Two boots in a row ended in a checkstop,

	pu.core ... (COREFIR[14]) Machine check and ME = 0

and the third went through. QEMU's powernv9 machine with that memory
size and 32 threads, the Petitboot kernel of that firmware (7.4) and
two kernels with their initramfs from the machine, does it on 4 of 32
boots. QEMU's log of one, from an earlier round of 16 boots with the
same result at the same address:

	Raise exception at c0000000000148c4 => MCHECK (1) error=200000
	Raise exception at 0000000000000e40 => MCHECK (1) error=200000
	Entering checkstop state: machine check with MSR[ME]=0

The first address is the load of regs->msr in enable_kernel_altivec().
A second machine check follows, at 0xe40 or 0xe44, and is what stops
the machine; why that one happens has not been looked into.

To see the overwrite, the 6.12.123 of op-build, with its patches and
its skiroot configuration, was made to print the address of current
and of the segments before the copy. In each of 40 boots the task
struct is inside the segment of the kernel that is loaded, for
example, with one of the two kernels,

	current c000000003a6c100
	segment 1 24d0000-59a0000

and 3 of the 40 stop at the same load. Which do follows from what the
loaded kernel has at that place. Taking from the file of the loaded
kernel the word that lands on the count and the one that lands on
thread.regs, a boot should stop when the first has no interrupt bits
and the second is neither NULL nor an address in memory. That holds
for 3 boots of the 40, and they are the 3 that stopped; in each the
word on the count is 60000000, a nop. The address above has it for
that kernel, came up twice and stopped both times. The 40 boots have
31 different pairs of kernel and address, and the 3 that stopped have
2 of them. One boot had a count without interrupt bits and came up:
the word on thread.regs was 60000000484641c9, which in real mode is
an address in memory. No boot had such a count with NULL. So the task
struct is overwritten on every boot here, and the machine stops when
the wrong piece of the loaded kernel lands on it, which is why it
depends on the kernel that is loaded and on where the task struct
happens to be, and was about one boot in ten here.

Have current be init_task for the copy, and set the count there. That
gives the count a place the copy leaves alone, as it had before the
commit above: init_task is part of the kernel image, and
machine_kexec_prepare() refuses a segment that starts below _end.
current comes from the PACA, and the CPU is moved to the static
kexec_paca at this point, so it is that PACA's pointer that is set.
Keeping copy_page() off VMX some other way would leave current
pointing into the segment for whatever else looks at it.

None of it is done for a crash kernel, by the test that already decides
kexec_prepare_cpus() above. No segment is copied then, and the dump
keeps the task that crashed as current of its CPU, with its flags and
count as they were, which the two lines that go also overwrote.

With this, in the same QEMU set-up:

	Petitboot kernel	without this	with this
	7.4			4 of 32		0 of 64
	6.12.123		3 of 40		0 of 40

In all 40 boots of 6.12.123 with this the task struct of the caller
is inside the segment as before, and 2 of them are ones that the rule
above says would have stopped. The Blackbird has gone through
Petitboot 6 times with the 7.4 kernel with this, which says little
given how often it fails.

The other ways in were tried in QEMU with the kernel this is based on:
ppc64le_defconfig with kexec_file and crash dump added, ftrace,
KEXEC_SIG and debug information off, and the print. It ran on powernv9
and in a pseries guest under TCG, each with radix and with hash, 16 GB
and 8 threads, and loaded the distribution's kernel of the machine
with kexec_load and with kexec_file; on PowerNV also the machine's
other kernel, and in a few boots the build of itself with this.
Without this, 136 boots:

				boots	inside	failed
	PowerNV, kexec_load	38	20	1
	PowerNV, kexec_file	38	21	4
	guest, kexec_file	40	33	3
	guest, kexec_load	20	0	0

where inside counts the boots with the task struct inside a segment.
Five of the failures are the machine check at the same load, at
c000000000018e24 in this kernel: four on PowerNV, with radix and with
hash, and one in the guest with radix, which takes five more in printk
and is then silent. Two are in the guest with hash, where the copy
runs with the MMU on: nothing comes after the switchover message.
Those two got to the switchover at the usual speed and were silent for
the rest of a limit of 200 seconds, some 165. The rule above picks six
of these seven and no boot that went through. The seventh, one of the
two with hash, has 0x16 for the pointer, which is memory in real mode
and is not with the MMU on.

The eighth is the half of the rule the Petitboot boots did not test.
On PowerNV with hash the task struct was on the relocation entries of
the loaded kernel, and both words were 0x16, R_PPC64_RELATIVE. What the
running kernel has at 0x16 + 264 has MSR_VEC and a transaction state
bit set, so check_if_tm_restore_required() stored it in
thread.ckpt_regs.msr, which was the addend of a relocation. Nothing
stopped; the loaded kernel started and took an Oops in
event_create_dir() on the pointer made from it, 012040e217e05465.

With this, 72 boots, 6 of each of the 12 kinds, have the task struct
inside a segment in 32, and 68 get to the loaded kernel. The 4 that do
not are in the guest with hash and were cut off by the same limit of
200 seconds, on a machine that was then busy with other work: they
got to the switchover in about twice the usual time, and 2 of them
have the task struct outside every segment. 24 more boots of those
two kinds with a limit of 15 minutes all got there, the whole run
taking 144 to 223 seconds. Before the test for kdump was added, which
changes nothing when it is not one, 136 boots of these kinds had the
task struct inside a segment in 72, and none failed; the rule says 8
of them would have stopped. In the guest the distribution's kernel,
loaded with kexec_file, starts and then does not find its initramfs,
with this and without, which is something else.

For kdump, with this the capture kernel came up and read from
/proc/vmcore in 37 of 40 boots, 5 of each machine and MMU with
kexec_load and with kexec_file. The other 3 are in the guest and did
not get to the capture kernel in 7 minutes. That happens without this
too: with a limit of 15 minutes, 2 of 24 guest boots without it and 4
of 24 with the earlier version. Two boots that stopped like that, one
without this and one with the earlier version, have the CPU that
panicked in pseries_cause_nmi_ipi(), before this function is called;
none of the 3 was looked at. crash reads dumps taken with this from
the guest, with radix and with hash, and they have the task that
panicked as current of its CPU.

The Petitboot numbers above for 7.4, and the Blackbird's boots, are
also from before the test for kdump was added; those for 6.12.123
have it. Not tested: a guest under KVM or PowerVM, and other than
the Petitboot boots nothing on hardware, so no kdump there.

The 7.4 kernels are those of a firmware build of my own for that
machine. The 6.12.123 kernels differ from what op-build makes: they
were built with the distribution's compiler, have the NVMe and ext4
drivers built in where the configuration has modules, have the root
file system of the 7.4 build inside, and both carry the print.

Fixes: ed1cd6deb013 ("powerpc: Activate CONFIG_THREAD_INFO_IN_TASK")
Cc: stable@vger.kernel.org # v5.1+
Signed-off-by: Trung Lê <8@tle.id.au>
---
 arch/powerpc/kexec/core_64.c | 21 ++++++++++++++-------
 1 file changed, 14 insertions(+), 7 deletions(-)

diff --git a/arch/powerpc/kexec/core_64.c b/arch/powerpc/kexec/core_64.c
index 58c13a59b93b..2e423bcaeccb 100644
--- a/arch/powerpc/kexec/core_64.c
+++ b/arch/powerpc/kexec/core_64.c
@@ -12,6 +12,7 @@
 #include <linux/smp.h>
 #include <linux/thread_info.h>
 #include <linux/init_task.h>
+#include <linux/sched/task.h>
 #include <linux/errno.h>
 #include <linux/kernel.h>
 #include <linux/cpu.h>
@@ -347,13 +348,6 @@ void default_machine_kexec(struct kimage *image)
 
 	printk("kexec: Starting switchover sequence.\n");
 
-	/* switch to a staticly allocated stack.  Based on irq stack code.
-	 * We setup preempt_count to avoid using VMX in memcpy.
-	 * XXX: the task struct will likely be invalid once we do the copy!
-	 */
-	current_thread_info()->flags = 0;
-	current_thread_info()->preempt_count = HARDIRQ_OFFSET;
-
 	/* We need a static PACA, too; copy this CPU's PACA over and switch to
 	 * it. Also poison per_cpu_offset and NULL lppaca to catch anyone using
 	 * non-static data.
@@ -370,6 +364,19 @@ void default_machine_kexec(struct kimage *image)
 		printk("kexec: Unshared all shared pages.\n");
 	}
 
+	/*
+	 * The copy may overwrite the task struct of the task that got us
+	 * here, and the preempt count that keeps copy_page() from using VMX
+	 * with it. Have current be init_task, which is in the kernel image:
+	 * no segment may go there, see machine_kexec_prepare(). Nothing is
+	 * copied for a crash kernel, and the dump should show what ran here.
+	 */
+	if (!kdump_in_progress()) {
+		init_task.thread_info.flags = 0;
+		init_task.thread_info.preempt_count = HARDIRQ_OFFSET;
+		kexec_paca.__current = &init_task;
+	}
+
 	paca_ptrs[kexec_paca.paca_index] = &kexec_paca;
 
 	setup_paca(&kexec_paca);
-- 
2.98.0


