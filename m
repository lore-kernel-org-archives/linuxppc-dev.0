Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1A65606A333
	for <linuxppc-dev@archiver.kernel.org>; Mon, 21 Dec 2026 13:40:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Sk0XkWa3
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jtKBS3PMzz30Wh;
	Tue, 22 Dec 2026 00:40:00 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797860400;
	cv=none; b=gxyL+a0YZbb2H+yq/3ab3h8UHTeJPQ4dmjWqdLQwOoLacgzEK4VzqN/l11Z6JGSK/q4r2DrHN8ybzlgf0sam1LYvJu5R5o5YLnrfwk16TJ9uK+ldpDdalLAogpzssX8nQz6XcsqpDhvSMBeUcxxM3DqD9BfS+eV79TiQ06KnBXGI0wnY43jyH6jVfkYKs/Akb/v87b6y+EU9UDGDVAZeKBvl1u8X060Wb6ZqI4n35KN8SVXUguF1tsqwCEI/2Cgc/56ozLkydTsldgMtvDnypnAaqlrlSmb4P+ePn0l9sjKKG8D5hgM5Zij0OoDc3zPh1FlQ0lFkpRRN2tCXCKpyQw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797860400; c=relaxed/relaxed;
	bh=0CAhYDNW1cFL/9Z1oGwkm09PQ1EjXCW+ubzOiWhuC+Y=;
	h=Message-ID:Date:MIME-Version:Subject:To:References:From:Cc:
	 In-Reply-To:Content-Type; b=iuvTie/jQ8ibQmg8JzW7dABE+LhWI+5PNNiLRwiowAZolIILvQoa3UUFq5YEFtfGEm1RLdDyBwjfqRCREFHF/O44D+EQz7lNcDYydESWYpMO6FVqavQs10ViJ8MgQzZPqE4xdYCstSXkrO9+Jc5Q8+cgcPXqWczUqnA3H79Y7xI9/IVi+vl+3MmntvkO8zAibAH+cpW7lD1wGnkOQPTNV19wROQN8XNeygJpo/w4EX4ut6enT+eKLGdi2G4IFr5/AFsyLke7jkwXb6egIThsvVCLMptSGOHwP8nqHacnMVHX2i2h3OOru8Ad3opvF66ww4fpMlKhC5ozNTBWaCw80g==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Sk0XkWa3; dkim-atps=neutral; spf=pass (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=sshegde@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Sk0XkWa3;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=sshegde@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jtKBQ6jbqz2yhb
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 22 Dec 2026 00:39:58 +1100 (AEDT)
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBUGiO1561416;
	Mon, 21 Dec 2026 13:39:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=0CAhYD
	NW1cFL/9Z1oGwkm09PQ1EjXCW+ubzOiWhuC+Y=; b=Sk0XkWa3gO0MNF1mWBtTpo
	US9TIsvNMlqj6GFTGJHl/f6aGGq0AZDBgQO/KoRjgelN4ptpsBXIEySqCoenLC/G
	C07fkof6eK3NLh6XJbdKtna+5rUQWtfYIMyyQk5ERHnU3iy4rItAfkZ2vaujRNjs
	yXrbGVrf9l19Ay0arLOQ/6jNZrYORlkpxXqSOvCj8vz1EbGhkq8EDcm/m0zyiJuN
	SYIbeCUbJ/bvzv27FppM5VlOttgwJG1j2fWxwD/aqo8b4+Dcz0lr1T1+7C5KBeYz
	3u0Z3XIXf9DK/HvJ8Vpluuvmq0+3mpl+cf9PONkpcTkwgw2p5qfTAS+7WuIw7YzQ
	==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jnkp50t1m-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 13:39:23 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBYHMD3326986;
	Mon, 21 Dec 2026 13:39:23 GMT
Received: from smtprelay03.fra02v.mail.ibm.com ([9.218.2.224])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jp6xyck4c-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 13:39:23 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (smtpav02.fra02v.mail.ibm.com [10.20.54.101])
	by smtprelay03.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BLDdJJK31457548
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 21 Dec 2026 13:39:19 GMT
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 3544320043;
	Mon, 21 Dec 2026 13:39:19 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id C78B920040;
	Mon, 21 Dec 2026 13:39:04 +0000 (GMT)
Received: from [9.39.19.157] (unknown [9.39.19.157])
	by smtpav02.fra02v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 21 Dec 2026 13:39:04 +0000 (GMT)
Message-ID: <f3e2aabd-a818-4c72-a72b-9f67705a733d@linux.ibm.com>
Date: Mon, 21 Dec 2026 19:09:03 +0530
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
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH V3] powerpc: Support for generic TIF bits
To: "Mukesh Kumar Chaurasiya (IBM)" <mkchauras@gmail.com>
References: <20261221125502.609880-1-mkchauras@gmail.com>
From: Shrikanth Hegde <sshegde@linux.ibm.com>
Content-Language: en-US
Cc: maddy@linux.ibm.com, mpe@ellerman.id.au, npiggin@gmail.com,
        chleroy@kernel.org, ritesh.list@gmail.com, bigeasy@linutronix.de,
        clrkwllms@kernel.org, rostedt@goodmis.org, msuchanek@suse.de,
        atrajeev@linux.ibm.com, renzo@cs.unibo.it, agordeev@linux.ibm.com,
        bwiedemann@suse.de, mchauras@linux.ibm.com,
        linuxppc-dev@lists.ozlabs.org, linux-rt-devel@lists.linux.dev,
        Venkat Rao Bagalkote
 <venkat88@linux.ibm.com>,
        Samir M <samir@linux.ibm.com>
In-Reply-To: <20261221125502.609880-1-mkchauras@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMSBTYWx0ZWRfX8R9NIEpV2F/Q
 y23gFUbyOBAhnAdu1Vbkg9YnoF94WnzPjR/Cn/qaYfpyt0ie+yLUJJti/1qMtM2NR/kfD3jy6ps
 uxGCYtKH4UsN7VOQsydLdVx9NEFMTts=
X-Proofpoint-GUID: u4s5irrtSiRy4VGbsbOKfGoTdubNrE_Q
X-Proofpoint-ORIG-GUID: GgQKysZE7IioD05s10dWTrzr8ualbG7x
X-Authority-Analysis: v=2.4 cv=ccZHPXDM c=1 sm=1 tr=0 ts=6b292c0c cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VwQbUJbxAAAA:8
 a=pGLkceISAAAA:8 a=rO_idjbHCiTLqJDAzesA:9 a=QEXdDO2ut3YA:10 a=O8hF6Hzn-FEA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMSBTYWx0ZWRfX2dhtFLC4y8i1
 7ARkAX8UNz7wkFsYSqOsbylA2aAgG253fDsC8m4CX2k+S4JaDSk1UsFrofWdd7DFJfmAsAuA10J
 haEfP9khY7ibjFqH+Qg/CjgCw5Vg5C1QplVSOfm/Ol91grCNF5q55wTUlKHLPwJjUlnS9UrraTT
 ECRyDQu3euuKafuanA9iWxAcpCmSusdsWulrMoDd0eimf3mtfPHRsSvA3qpL13FpcWaRrIFWCls
 GkuMwko+5sZn46o6PRyNAur9Z7f1kZsjk9ZGk5ybblustSQffB9M3Ptsqli2Vmu5qMz4FApc5PZ
 jWOlf/ihcXYCMNn/ssYO/VTjHISP1459/uyR3PNTvgHMwVLxutkokCmPw6anhP0gMR4+0uwEz+6
 UQbV5bAYllzJ1UjV6Y9CK5NQsb1aeBHZu7VaG1CvH+mx4wcLf0N1OMYQv6bRvUwxcMS1K6797ie
 O/ggSAX3D1XLJTUpOhA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 adultscore=0 impostorscore=0 priorityscore=1501
 phishscore=0 clxscore=1011 malwarescore=0 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210031
X-Spam-Status: No, score=-15.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Mukesh.

Thanks for following this up.
Also please ensure to run ltp and our CI suite to not see any surprises.

+cc venkat, samir,

On 12/21/26 6:25 PM, Mukesh Kumar Chaurasiya (IBM) wrote:
> powerpc already uses GENERIC_ENTRY for the irq entry/exit path.  That
> means the generic entry code handles all the arch-independent
> thread_info flags (TIF_SIGPENDING, TIF_NOTIFY_RESUME, TIF_NOTIFY_SIGNAL,
> TIF_NEED_RESCHED, TIF_NEED_RESCHED_LAZY, TIF_UPROBE, TIF_PATCH_PENDING,
> TIF_MEMDIE, TIF_RSEQ, TIF_HRTIMER_REARM, TIF_USER_RETURN_NOTIFY) on
> behalf of the arch.  The only remaining blocker was that powerpc defined
> its own bit numbers for those flags, which conflicted with the layout
> required by the common header include/asm-generic/thread_info_tif.h.
> 
> This patch selects HAVE_GENERIC_TIF_BITS and switches powerpc's
> thread_info.h over to include <asm-generic/thread_info_tif.h> for the
> arch-independent bits, using HAVE_TIF_NEED_RESCHED_LAZY to opt in to
> the lazy-preemption flag.  The powerpc-private bits (TIF_RESTORE_TM,
> TIF_SINGLESTEP, TIF_RESTOREALL, TIF_NOERROR, TIF_EMULATE_STACK_STORE,
> TIF_ELF2ABI, TIF_POLLING_NRFLAG, TIF_32BIT, TIF_SYSCALL_RET) are
> renumbered to start at bit 16, which is the reserved range for arch use.
> 
> Enabling HAVE_GENERIC_TIF_BITS unlocks the following features that were
> previously unavailable on powerpc because their Kconfig dependencies
> could not be satisfied:
> 
>    1. RSEQ_SLICE_EXTENSION (CONFIG_RSEQ_SLICE_EXTENSION)
>       Allows userspace to register an RSEQ critical section and request
>       a limited time-slice extension when the task is about to be
>       preempted.  The kernel grants the extension (via the RSEQ shared
>       data ABI) so the critical section can complete, avoiding the
>       thundering-herd problem where many threads spin on the same
>       lock/resource after a preemption.  This feature requires a
>       dedicated TIF_RSEQ bit, which only exists when HAVE_GENERIC_TIF_BITS
>       is set.  Depends on: RSEQ && HIGH_RES_TIMERS && GENERIC_ENTRY &&
>       HAVE_GENERIC_TIF_BITS.
> 
>    2. HRTIMER_REARM_DEFERRED (CONFIG_HRTIMER_REARM_DEFERRED)
>       Defers re-arming of the hrtimer interrupt to the return-to-user
>       path, using the dedicated TIF_HRTIMER_REARM bit.  This avoids
>       redundant hrtimer_interrupt() invocations within the same tick
>       period and reduces latency jitter for high-resolution timer users
>       (e.g., PREEMPT_RT workloads, audio, real-time tasks).  Depends on:
>       GENERIC_ENTRY && HAVE_GENERIC_TIF_BITS && HIGH_RES_TIMERS &&
>       SCHED_HRTICK.
> 
>    3. Dedicated TIF_RSEQ flag (fast-path RSEQ handling)
>       Without HAVE_GENERIC_TIF_BITS, TIF_RSEQ falls back to aliasing
>       TIF_NOTIFY_RESUME, forcing the generic entry slow-path to run on
>       every return-to-user for all RSEQ-registered threads.  With the
>       dedicated bit, the fast path can skip RSEQ work unless the flag
>       is actually set, reducing overhead in the common case.
> 
>    4. TIF_USER_RETURN_NOTIFY
>       The generic bit for the user-return-notifier subsystem
>       (kernel/user-return-notifier.c).  Used by KVM on x86 to lazily
>       restore guest MSRs; having the generic bit available means future
>       powerpc KVM work can use the same infrastructure.
> 
> The arch-specific bits that do not exist in the generic header retain
> their private numbering in the powerpc-reserved range (bits 16+), so
> no existing powerpc functionality is affected.
> 
> Tested on powerpc (POWER11 pSeries CONFIG_RSEQ=y +
> CONFIG_RSEQ_SLICE_EXTENSION=y + CONFIG_HRTIMER_REARM_DEFERRED=y):
> 
>    * tools/testing/selftests/rseq/ -- all tests pass (basic_test,
>      param_test, basic_percpu_ops_test, syscall_errors_test,
>      slice_test via run_timeslice_test.sh)
>    * tools/testing/selftests/timers/hrtimer-rearm.sh -- deferred=1
>      events observed; no new dmesg warnings
>    * Boot and basic workload testing shows no regression
> 
> Signed-off-by: Mukesh Kumar Chaurasiya (IBM) <mkchauras@gmail.com>
> ---
> This patch is applicabe on powerpc/next-test
> 
> Changelog:
> V2 -> V3:
>   - Rebased to latest powerpc/next-test
> V2: https://lore.kernel.org/all/20261027074710.129819-1-mkchauras@gmail.com/
> 
> V1 -> V2:
>   - Commit message updated
> V1: https://lore.kernel.org/all/20261021144453.232372-2-mkchauras@gmail.com/
> 
>   arch/powerpc/Kconfig                   |  1 +
>   arch/powerpc/include/asm/thread_info.h | 34 +++++++++-----------------
>   2 files changed, 12 insertions(+), 23 deletions(-)
> 
> diff --git a/arch/powerpc/Kconfig b/arch/powerpc/Kconfig
> index c3b6cd655606..46e4b8398aa4 100644
> --- a/arch/powerpc/Kconfig
> +++ b/arch/powerpc/Kconfig
> @@ -255,6 +255,7 @@ config PPC
>   	select HAVE_FUNCTION_GRAPH_TRACER
>   	select HAVE_FUNCTION_TRACER		if !COMPILE_TEST && (PPC64 || (PPC32 && CC_IS_GCC))
>   	select HAVE_GCC_PLUGINS
> +	select HAVE_GENERIC_TIF_BITS
>   	select HAVE_HARDLOCKUP_DETECTOR_ARCH	if PPC_BOOK3S_64 && SMP
>   	select HAVE_HARDLOCKUP_DETECTOR_PERF	if PERF_EVENTS && HAVE_PERF_EVENTS_NMI
>   	select HAVE_HW_BREAKPOINT		if PERF_EVENTS && (PPC_BOOK3S || PPC_8xx)
> diff --git a/arch/powerpc/include/asm/thread_info.h b/arch/powerpc/include/asm/thread_info.h
> index 8ea422efcff3..93e9e03a6454 100644
> --- a/arch/powerpc/include/asm/thread_info.h
> +++ b/arch/powerpc/include/asm/thread_info.h
> @@ -93,43 +93,31 @@ void arch_setup_new_exec(void);
>   
>   #endif /* __ASSEMBLER__ */
>   
> +#define HAVE_TIF_NEED_RESCHED_LAZY
> +
> +#include <asm-generic/thread_info_tif.h>
>   /*
>    * thread information flag bit numbers
>    */
> -#define TIF_SIGPENDING		1	/* signal pending */
> -#define TIF_NEED_RESCHED	2	/* rescheduling necessary */
> -#define TIF_NOTIFY_SIGNAL	3	/* signal notifications exist */
> -#define TIF_RESTORE_TM		5	/* need to restore TM FP/VEC/VSX */
> -#define TIF_PATCH_PENDING	6	/* pending live patching update */
> -#define TIF_SINGLESTEP		8	/* singlestepping active */
> -#define TIF_NEED_RESCHED_LAZY	9       /* Scheduler driven lazy preemption */
> -#define TIF_RESTOREALL		11	/* Restore all regs (implies NOERROR) */
> -#define TIF_NOERROR		12	/* Force successful syscall return */
> -#define TIF_NOTIFY_RESUME	13	/* callback before returning to user */
> -#define TIF_UPROBE		14	/* breakpointed or single-stepping */
> -#define TIF_EMULATE_STACK_STORE	16	/* Is an instruction emulation
> +#define TIF_RESTORE_TM		16	/* need to restore TM FP/VEC/VSX */
> +#define TIF_SINGLESTEP		17	/* singlestepping active */
> +#define TIF_RESTOREALL		18	/* Restore all regs (implies NOERROR) */
> +#define TIF_NOERROR		19	/* Force successful syscall return */
> +#define TIF_EMULATE_STACK_STORE	20	/* Is an instruction emulation
>   						for stack store? */
> -#define TIF_MEMDIE		17	/* is terminating due to OOM killer */

TIF_MEMDIE is an independent cleanup. I would prefer to see it in different patch.
(Though it is one line code and seems to be a dead code)

>   #if defined(CONFIG_PPC64)
> -#define TIF_ELF2ABI		18	/* function descriptors must die! */
> +#define TIF_ELF2ABI		21	/* function descriptors must die! */
>   #endif
> -#define TIF_POLLING_NRFLAG	19	/* true if poll_idle() is polling TIF_NEED_RESCHED */
> -#define TIF_32BIT		20	/* 32 bit binary */
> +#define TIF_POLLING_NRFLAG	22	/* true if poll_idle() is polling TIF_NEED_RESCHED */

TIF_POLLING_NRFLAG defined by include/asm-generic/thread_info_tif.h.

#ifdef HAVE_TIF_POLLING_NRFLAG
# define TIF_POLLING_NRFLAG     6       // idle is polling for TIF_NEED_RESCHED
# define _TIF_POLLING_NRFLAG    BIT(TIF_POLLING_NRFLAG)
#endif

So, please remove it.

> +#define TIF_32BIT		23	/* 32 bit binary */
>   
>   /* as above, but as bit values */
> -#define _TIF_SIGPENDING		(1<<TIF_SIGPENDING)
> -#define _TIF_NEED_RESCHED	(1<<TIF_NEED_RESCHED)
> -#define _TIF_NEED_RESCHED_LAZY	(1<<TIF_NEED_RESCHED_LAZY)
> -#define _TIF_NOTIFY_SIGNAL	(1<<TIF_NOTIFY_SIGNAL)
>   #define _TIF_POLLING_NRFLAG	(1<<TIF_POLLING_NRFLAG)
>   #define _TIF_32BIT		(1<<TIF_32BIT)
>   #define _TIF_RESTORE_TM		(1<<TIF_RESTORE_TM)
> -#define _TIF_PATCH_PENDING	(1<<TIF_PATCH_PENDING)
>   #define _TIF_SINGLESTEP		(1<<TIF_SINGLESTEP)
>   #define _TIF_RESTOREALL		(1<<TIF_RESTOREALL)
>   #define _TIF_NOERROR		(1<<TIF_NOERROR)
> -#define _TIF_NOTIFY_RESUME	(1<<TIF_NOTIFY_RESUME)
> -#define _TIF_UPROBE		(1<<TIF_UPROBE)
>   #define _TIF_EMULATE_STACK_STORE	(1<<TIF_EMULATE_STACK_STORE)
>   
>   #define _TIF_USER_WORK_MASK	(_TIF_SIGPENDING | _TIF_NEED_RESCHED | \


