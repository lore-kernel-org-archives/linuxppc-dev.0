Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E165606A32D
	for <linuxppc-dev@archiver.kernel.org>; Fri, 18 Dec 2026 10:28:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=cOoCVKJl
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jrP4V0LC0z3bbY;
	Fri, 18 Dec 2026 21:28:10 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797589689;
	cv=none; b=KcdNtXe0jZd0OdLYgPK+QDdFxep9NtPY5PGwRKUIy/YAcWk1LYaKa0NzfpmmnlLEXO3trkSf8wmkGQHgw5OWsM2qQ6ZZx/9tBSCBk+2NphLJVdkHN1dDSvackDAxOo9VOvdIfecNI46GdpPNZh+B6FYhHjJjOLtkMJKCDfo3g0NfDAu9KqC1VKJyB2skbtf72nZmoo25spKCzRRfFH0U8C3+zV8K7X+MQRDi361qNxWFl9eiR/GaLRPRIQkcViJtohbmLe3hmhj2GaCRboj8XgfLmexKEaJ+0tx3Ep//5lmNRJSHhM4UA31Y0H2PFDWvnC+99GJKrO+aweYYF3T5oQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797589689; c=relaxed/relaxed;
	bh=o9lJj9Dsbj75EflJvXVzPeRVS/ZvMj+C7DYTxIBBFJY=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type; b=NOZ3WGRsybGGKI1Ngdzozmsdh4fDeLZhUAGeoHytt8g291athNxJXzpVgVtnlK8SkOejJACeKMayW80VSfYf594UU8YzHdaNGaiLZKvvohUA8W798rqpzYq3SF8RQQbKfeXNSfDLTiYWx/wPagZTjy5d9A0mBbuFM4H2PCwA3z1xIoB+hD+v2m8aMQXm8u6VIhKi71Uec33IcIBbV2UY4rijZ7fSNc5l9R78suGT39WluL6jqF8E0hAVQ2gB0A1HDEnG4vb8aIMICpGJx+xuABpYQT++KYHiUgEAdHzTID3VYvp9OHE08hQzayv2vKDhXh9OWtIcZaCJSSTJzfrYWQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=cOoCVKJl; dkim-atps=neutral; spf=pass (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=samir@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=cOoCVKJl;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=samir@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jrP4S68D1z3bWX
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 18 Dec 2026 21:28:08 +1100 (AEDT)
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7UHkt686185;
	Fri, 18 Dec 2026 10:27:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=o9lJj9
	Dsbj75EflJvXVzPeRVS/ZvMj+C7DYTxIBBFJY=; b=cOoCVKJlfBV0ZcYGH2goy5
	YNITydOCOrkHuy1W1nlA4v8QpcqlClPEvTiouR48CJnkPZzR3Aehd8XWHSIqw7iK
	f/CPj3OtDzUSnlb4LSqZXqXn80P7HE9FMYJcssPdaM6xQnv5TCZK3HZ7MP6exfBv
	4XjNUuUgJXszXxW13srpfSHOgFNXZQuh81JQAJaeEMBcBP0i9uNU3WLMlDF+pToe
	WDBps0EMs7doMNmgPTjU9M4yf6DRBDXZL98cSSnBDiH2Flzbx9UtQ1MTe7RzKuhy
	6u8Q9hbhtQZ5dsaQ523itcRnXT3dweyK8UgDG3m37RwEobJp4Iz6xCsrK43uu+Bw
	==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgyfwr82p-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 18 Dec 2026 10:27:46 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7YJFi1995984;
	Fri, 18 Dec 2026 10:27:45 GMT
Received: from smtprelay03.dal12v.mail.ibm.com ([172.16.1.5])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jknvfhpnh-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 18 Dec 2026 10:27:45 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com [10.241.53.102])
	by smtprelay03.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BIARiYQ32965160
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 18 Dec 2026 10:27:44 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 2C74F58063;
	Fri, 18 Dec 2026 10:27:44 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id DA1AE58056;
	Fri, 18 Dec 2026 10:27:39 +0000 (GMT)
Received: from [9.123.5.193] (unknown [9.123.5.193])
	by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Fri, 18 Dec 2026 10:27:39 +0000 (GMT)
Message-ID: <ea1feb13-e98b-4f3d-9041-940e878e132b@linux.ibm.com>
Date: Fri, 18 Dec 2026 15:57:38 +0530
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
Subject: Re: [RFC 0/3] powerpc64: Preempt count optimizations
To: Shrikanth Hegde <sshegde@linux.ibm.com>,
        Venkat Rao Bagalkote <venkat88@linux.ibm.com>
Cc: mpe@ellerman.id.au, npiggin@gmail.com, christophe.leroy@csgroup.eu,
        linux-kernel@vger.kernel.org, ritesh.list@gmail.com,
        peterz@infradead.org, boqun@kernel.org, will@kernel.org,
        jhladky@redhat.com, paulmck@kernel.org, maddy@linux.ibm.com,
        linuxppc-dev@lists.ozlabs.org
References: <20261002164619.1455143-1-sshegde@linux.ibm.com>
 <3e9d9576-0af3-4922-b8bf-37f9127cdb01@linux.ibm.com>
Content-Language: en-US
From: samir <samir@linux.ibm.com>
In-Reply-To: <3e9d9576-0af3-4922-b8bf-37f9127cdb01@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Authority-Analysis: v=2.4 cv=Rb4FmFtv c=1 sm=1 tr=0 ts=6b250aa2 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=U7nrCbtTmkRpXpFmAIza:22 a=VwQbUJbxAAAA:8
 a=VnNF1IyMAAAA:8 a=WsHKUha7AAAA:8 a=bGCL4C3P6Q9ctwMevogA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=H4LAKuo8djmI0KOkngUh:22
X-Proofpoint-ORIG-GUID: DnxHNbfYIAkBLqT0yCK0mfT-qGTCCw1q
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfX6E+kZnvxG85a
 cnQAKMKYo5cIU6Rvxtmz8E/oaTF+pVzfwpMrSkRqH2fdokbu2+yXN98wQBANuVLihAdTuQZS1q3
 KH/74aTq5nr8MabsY+cJZNkg3WUM66s=
X-Proofpoint-GUID: RqEs-eDwE_HvvXCTZvNK60sqx3c04AcV
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfXxFu5aPh5Arjr
 OVMvS6FSBRnWxFrE3SoGcAg+SqAZVvuW1XyhrD5BWCLz2cfyyb10DMW7TczdwWJS2WsxqXhJODH
 ikduA0UwHECabR9LHOmmn+6oWJo80YrGnfsH/aCdlGU6Sog33gZ7sEkpNVYaWVF+g5VbbM0mEsm
 hf/5sFTuAJPYN9FwH/UmvTXW65c9YDlE0WtVdVt9G0vPkI5V84pEyDwwOMHF1I+rIHxAhlbAEkc
 fKQP9V+/AJ3Evi5kI/9Vy/ORrPMt+jBhBtboOb5rV5H4/EK40IfEZMR2FN5qY5zL9CjkO6GhX2O
 xoqQxHtbzCOb3c3pBiDPFFZlZ0WHG933N0Rph6WgkAJCKfMMhGy9re9RUlFfDaoaVIwFWOFh7sH
 NZRLGcWNRBksYnVyB36wu//JnAii6WwT0d9l227sBbi65v0H2R6akDtujxOwKL2bOtljbOTyaT4
 6tGnWNoRz/DhNCiLA9w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 impostorscore=0 phishscore=0 clxscore=1011
 priorityscore=1501 malwarescore=0 adultscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180039
X-Spam-Status: No, score=-10.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Shrikanth,

On 17/11/26 11:17 pm, Shrikanth Hegde wrote:
> venkat, Samir,
>
> Could you run CI suite, or LTP test suite and your standard set of tests
> to see if it holding good functionally?
>
> On 10/2/26 10:16 PM, Shrikanth Hegde wrote:
>> This is an RFC and initial implementation of the idea which was 
>> discussed
>> in few threads. [1][2][3]
>>
>> It is lightly tested, but given changes are involving the core api,
>> it definitely needs more testing. Also I need to investigate the
>> patches in more detail and likely changelogs needs update too.
>>
>> Please go ahead and try to see if works/breaks for you.
>>
>> Ideas in brief:
>>
>> 1. Move preempt count to PACA.
>>     preempt count in PACA is better as it make it direct access from 
>> r13 instead of
>>     obtaining from thread info.
>>
>> 2. Fold need_resched into preempt count.
>>     Also it was noted that adopting similar style of folding 
>> need_resched
>>     into preempt count as ARM64 is better as it helps load-store 
>> archs and
>>     helps to avoid accessing thread info in fast paths.
>>
>> 3. Enable HAS_SEPARATE_PREEMPT_RESCHED_BITS.
>>     While there enable the HAS_SEPARATE_PREEMPT_RESCHED_BITS which is a
>>     recent trick to fold the NMI bits into preempt count(29-32bits)
>>     instead of using separate per_cpu count.
>>
>> [1] 
>> https://lore.kernel.org/all/e8efdade-161e-4efe-8bd3-abb12ad45dee@linux.ibm.com/
>> [2] 
>> https://lore.kernel.org/all/1eab63fc-b70d-41ef-b720-8ae77d8e56d8@linux.ibm.com/#t
>> [3] 
>> https://lore.kernel.org/all/20260805094219.GM687043@noisy.programming.kicks-ass.net/
>>
>> Below are hackbench results.
>>
>> Test                             Baseline    Patched   Gain
>> =============================================================
>> Hackbench process 10 groups         1.000x    0.991x   +0.88%
>> Hackbench process 20 groups         1.000x    0.972x   +2.81%
>> Hackbench process 30 groups         1.000x    0.976x   +2.37%
>> Hackbench process 40 groups         1.000x    0.979x   +2.11%
>> Hackbench process 50 groups         1.000x    0.980x   +2.05%
>> Hackbench process 60 groups         1.000x    0.982x   +1.79%
>> Hackbench thread 10  groups         1.000x    0.978x   +2.23%
>> Hackbench thread 20  groups         1.000x    0.971x   +2.93%
>> Hackbench process pipe 10 groups    1.000x    0.957x   +4.35%
>> Hackbench process pipe 20 groups    1.000x    0.977x   +2.32%
>> Hackbench process pipe 30 groups    1.000x    0.981x   +1.95%
>> Hackbench process pipe 40 groups    1.000x    0.981x   +1.93%
>> Hackbench process pipe 50 groups    1.000x    0.975x   +2.54%
>> Hackbench process pipe 60 groups    1.000x    1.024x   -2.37%
>> Hackbench thread pipe 10 groups     1.000x    0.970x   +3.04%
>> Hackbench thread pipe 20 groups     1.000x    0.981x   +1.89%
>>
>> Things tested(no warnings/crash):
>> - Build and boot.
>> - hackbench run.
>> - daytrader run.
>> - kexec.
>>
>> Shrikanth Hegde (3):
>>    powerpc64: move preempt count to paca
>>    powerpc64/preempt: Add need_resched bit inside preempt_count
>>    powerpc64/Kconfig: Enable HAS_SEPARATE_PREEMPT_RESCHED_BITS
>>
>>   arch/powerpc/Kconfig                   |   1 +
>>   arch/powerpc/include/asm/paca.h        |  12 +++
>>   arch/powerpc/include/asm/preempt.h     | 113 +++++++++++++++++++++++++
>>   arch/powerpc/include/asm/thread_info.h |  14 ++-
>>   arch/powerpc/kernel/paca.c             |   1 +
>>   arch/powerpc/kexec/core_64.c           |   2 +-
>>   6 files changed, 139 insertions(+), 4 deletions(-)
>>   create mode 100644 arch/powerpc/include/asm/preempt.h
>>
>
>
Ran basic boot tests and hackbench with and without the patches. The 
patched kernel repeatedly hit the “BUG: scheduling while atomic” error 
under hackbench load. The BUG was observed in three different forms 
(Traces 1–3). The performance differences between the patched and 
unpatched kernels were minor.


Test Envirement:
Architecture  : ppc64le
Cores     : 10
Processor mode : Dedicated
Kernel     : 7.4.0-rc7
Workload    : ./hackbench <N> process 100000 (thread and pipe variants)

Call traces observed (7.4.0-rc7-with-patch+):

Trace 1: ./hackbench 40 process 100000 (1600 tasks)
########################################
Reschedule at exit to user mode, preempt_count 0x2.
Reschedule at exit to user mode, preempt_count 0x2.
BUG: scheduling while atomic: hackbench/10838/0x00000002
CPU: 14 UID: 0 PID: 10838 Comm: hackbench Kdump: loaded Tainted: G    W  
     7.4.0-rc7-with-patch+ #2 PREEMPT(lazy)
Hardware name: IBM,9080-HEX Power11
Call Trace:
[c0000000c984fc10] dump_stack_lvl+0x8c/0xf0 (unreliable)
[c0000000c984fc40] __schedule_bug+0x68/0x8c
[c0000000c984fca0] __schedule+0x6b4/0x8e8
[c0000000c984fd70] schedule+0x48/0x12c
[c0000000c984fda0] exit_to_user_mode_loop+0xa0/0x7bc
[c0000000c984fe00] syscall_exit_prepare+0x1dc/0x49c
[c0000000c984fe50] system_call_vectored_common+0x168/0x2ec
---- interrupt: 3000 at 0x7fffa5132d34
The paired report in the same event has the same stack 
(hackbench/10840/0x00000000 on CPU 12). The same stack also appeared at 
hackbench 20 (800 tasks) and hackbench 30 (1200 tasks).

Trace 2: ./hackbench 10 process 100000 (400 tasks)
########################################
Sleep inside read(), preempt_count 0x2. This was the smallest run that 
failed. Four earlier runs of the same command had finished cleanly, at 
about 18 s each.
BUG: scheduling while atomic: hackbench/4005/0x00000002
CPU: 45 UID: 0 PID: 4005 Comm: hackbench Kdump: loaded Tainted: G    W  
     7.4.0-rc7-with-patch+ #2 PREEMPT(lazy)
Hardware name: IBM,9080-HEX Power11
Call Trace:
[c00000010ad177b0] dump_stack_lvl+0x8c/0xf0 (unreliable)
[c00000010ad177e0] __schedule_bug+0x68/0x8c
[c00000010ad17840] __schedule+0x6b4/0x8e8
[c00000010ad17910] schedule+0x48/0x12c
[c00000010ad17940] schedule_timeout+0x144/0x15c
[c00000010ad179f0] unix_stream_data_wait+0x148/0x218
[c00000010ad17a90] unix_stream_read_generic+0x23c/0xa54
[c00000010ad17bb0] unix_stream_recvmsg+0xb4/0xc0
[c00000010ad17c10] sock_recvmsg+0x9c/0x108
[c00000010ad17c50] sock_read_iter+0xc0/0x140
[c00000010ad17d00] vfs_read+0x248/0x378
[c00000010ad17db0] ksys_read+0x104/0x144
[c00000010ad17e00] system_call_exception+0x250/0x4a0
[c00000010ad17e50] system_call_vectored_common+0x15c/0x2ec
---- interrupt: 3000 at 0x7fffb4732d34
The paired report has the same stack (hackbench/4123/0x00000000 on CPU 
47). It was the first BUG of the boot and was printed “Not tainted”. The 
same stack also appeared at hackbench 30 (1200 tasks, PID 9864) and 
hackbench 50 (2000 tasks, PIDs 14566 and 13643).

Trace 3: ./hackbench 20 process 100000 (800 tasks)
########################################
HARDIRQ field underflow, preempt_count 0xff000001. The BUG appeared 
during the 4th run, after 3 runs had finished at about 35 s each. The 
4th run never printed its Time: line.
BUG: scheduling while atomic: hackbench/7066/0xff000001
CPU: 61 UID: 0 PID: 7066 Comm: hackbench Kdump: loaded Tainted: G    W  
     7.4.0-rc7-with-patch+ #2 PREEMPT(lazy)
Hardware name: IBM,9080-HEX Power11
Call Trace:
[c00000017b437c10] dump_stack_lvl+0x8c/0xf0 (unreliable)
[c00000017b437c40] __schedule_bug+0x68/0x8c
[c00000017b437ca0] __schedule+0x6b4/0x8e8
[c00000017b437d70] schedule+0x48/0x12c
[c00000017b437da0] exit_to_user_mode_loop+0xa0/0x7bc
[c00000017b437e00] syscall_exit_prepare+0x1dc/0x49c
[c00000017b437e50] system_call_vectored_common+0x168/0x2ec
---- interrupt: 3000 at 0x7fffb2732d34
The paired report has the same stack (hackbench/7236/0x00000000 on CPU 57).

SUMMARY OF TRACES
Trace Command          Tasks preempt_count Path into schedule()
1   hackbench 40 process   1600  0x2 syscall_exit_prepare -> 
exit_to_user_mode_loop
2   hackbench 10 process    400  0x2 read() -> unix_stream_data_wait -> 
schedule_timeout
3   hackbench 20 process    800  0xff000001  syscall_exit_prepare -> 
exit_to_user_mode_loop

Below are hackbench results.

Test                               Baseline Patched   Gain
=============================================================
Hackbench process 10 groups        1.000x 0.999x  +0.08%
Hackbench process 20 groups        1.000x 0.999x  +0.13%
Hackbench process 30 groups        1.000x 0.998x  +0.24%
Hackbench process 40 groups        1.000x 0.999x  +0.15%
Hackbench process 50 groups        1.000x 1.000x  -0.03%
Hackbench process 60 groups        1.000x 0.999x  +0.07%
Hackbench thread 10 groups         1.000x 1.005x  -0.47%
Hackbench thread 20 groups         1.000x 1.007x  -0.65%
Hackbench process pipe 10 groups   1.000x 0.994x  +0.63%
Hackbench process pipe 20 groups   1.000x 0.989x  +1.13%
Hackbench process pipe 30 groups   1.000x 0.988x  +1.21%
Hackbench process pipe 40 groups   1.000x 0.986x  +1.37%
Hackbench process pipe 50 groups   1.000x 0.988x  +1.22%
Hackbench process pipe 60 groups   1.000x 0.986x  +1.40%
Hackbench thread pipe 10 groups    1.000x 0.989x  +1.12%
Hackbench thread pipe 20 groups    1.000x 0.996x  +0.42%


Regards,
Samir


