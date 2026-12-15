Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A36E6606A324
	for <linuxppc-dev@archiver.kernel.org>; Tue, 15 Dec 2026 07:30:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=MM9jCPOQ
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jpTGt0r8wz30TY;
	Tue, 15 Dec 2026 18:30:30 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797319830;
	cv=none; b=n0Fhf+OroiiYACung7cnhetn9T8jaYIJE4BY8DkEdsWz8QgXPnewdmMvkGEmr7hK1VGjLp7HBbL5Xc36l2kwOglv4+urlkkyGACjFPU8COHs4NEBlUdJpGBafKWzJB6N+QOOS8lKQrp64xgE9rQCLD1IQKq+A0GW/PC+PuujVoVsJOHamPJDwgy9PnG9HIxlgwJJTThD49Ra2UkTmeEFjkb2cXA/QPxCQErmOwNm4YV5PS37UTl2M5wZ/HHwr1xKErTX6aqv5w87BsimsVdkePd1HkmgnFKPgWKiTE/L1Ts9ZVSaBImRE8Xuf/j7R1ojeSTIghyHOM20J3R0aaCfmQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797319830; c=relaxed/relaxed;
	bh=sW9HVBw9yoZn5e+GTZxzyEHTvrszoHp9rzVu50gwL2o=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type; b=k5g4NDB2MThcmNuRP1+VDA2vsbA8xlopng/hJ+RySJECYYkWZp7YE+afiSCRWRJxD+Hl8pFa2v95dSk64g26DW2RZnvfl/bTsJvM6K8ohM0DME+LuGKZz6vXnQVhp0Egb7WsncytJEgd1MgqYe5GSTh1eRjTvojfLfqhx7QosYWyhk388c7XRQakhiwr59qRr/u/S4LWPeRYocUWBcH7MGB5V2qTaQAbE4rCTE1XPDj0jmzmxSOj6xx/PJa+w6cO6kBU/w1WamDAcjM64DlHbxgWX6QSs2R5NKi6cO8qWE1rH9zulQe/N/GF0kYR8nsVSi0aCU4kViLnl4uTwvWz5g==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=MM9jCPOQ; dkim-atps=neutral; spf=pass (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=shivani@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=MM9jCPOQ;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=shivani@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jpTGr6Gr3z30Qv
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 15 Dec 2026 18:30:28 +1100 (AEDT)
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF3U96F1815288;
	Tue, 15 Dec 2026 07:30:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=sW9HVB
	w9yoZn5e+GTZxzyEHTvrszoHp9rzVu50gwL2o=; b=MM9jCPOQtwKGdAxntvwmmx
	rf3HW/CmgZ/ibRDbvJKKE1rz4omiQDsr7PyjYOrAWHHRoheVPMHwfQ0mK2lruNxB
	RkWfYvPKVOHGEXtUGTJh3E3DMansg9gIic/wza6d8/EFwrh/0W5LI8vFTukbuy/m
	Y5jRce6thWCYPegEIT72MlpKaqCM9fTkajmBKi3wzrY7O+F8BPY8FWClHgNop4dm
	LrB5G6Ex2Rp/S0nZtvF9GPYkQyVjwIGmqUYTJtFuIgKFcc+jlzlWOVfFBPtSpYh8
	Sr6w06OJZZQTfkPaMU0k/knCF8A7KZhi8/UnFu/n2XTYXFn3kaWpIE1gZrgPbl+A
	==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgyeme3aq-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 07:30:09 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF3JGk93317796;
	Tue, 15 Dec 2026 07:30:08 GMT
Received: from smtprelay05.wdc07v.mail.ibm.com ([172.16.1.72])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jhhkjrepa-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 07:30:08 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com [10.241.53.102])
	by smtprelay05.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BF7U6oF19137228
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 15 Dec 2026 07:30:07 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 5393758064;
	Tue, 15 Dec 2026 07:30:06 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 7BE0658063;
	Tue, 15 Dec 2026 07:30:01 +0000 (GMT)
Received: from [9.124.218.195] (unknown [9.124.218.195])
	by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Tue, 15 Dec 2026 07:30:01 +0000 (GMT)
Message-ID: <77475591-5369-4915-9fc4-ff239c21850b@linux.ibm.com>
Date: Tue, 15 Dec 2026 12:59:59 +0530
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
Subject: Re: [PATCH 1/2] powerpc/bpf: Support indirect calls to BPF
 subprograms
To: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
        linuxppc-dev@lists.ozlabs.org
Cc: maddy@linux.ibm.com, hbathini@linux.ibm.com, ast@kernel.org,
        daniel@iogearbox.net, andrii@kernel.org, eddyz87@gmail.com,
        shuah@kernel.org, bpf@vger.kernel.org, linux-kselftest@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261130070307.126765-1-shivani@linux.ibm.com>
 <210531b3-3c45-4bc2-ae94-585a455957bd@kernel.org>
Content-Language: en-US
From: Shivani Nittor <shivani@linux.ibm.com>
In-Reply-To: <210531b3-3c45-4bc2-ae94-585a455957bd@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAyOSBTYWx0ZWRfX0ANX2xzsaS6Y
 BHkDXbzeh/ufDtnjMvZvq3qlfqU8NmzzHY/kHgZqB8h3VS7BOjX3QSS7q4poRUrkYNhbbqNBaII
 J8wq9QrvnnFs92tu28wRm5QNTBMl1pE=
X-Proofpoint-GUID: JFV8dZH94fW_ZTlWXuxvY-gfhT5btWvo
X-Authority-Analysis: v=2.4 cv=Z4N5j3RA c=1 sm=1 tr=0 ts=6b20ec81 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=uAbxVGIbfxUO_5tXvNgY:22 a=VnNF1IyMAAAA:8
 a=lYj_tg945O3QMIG4zhQA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: Tg6c1cLO5xHxWi9yCdGWO1B_eLGYkeWk
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAyOSBTYWx0ZWRfX3aOIFbGW9zCL
 gXBiZfmQ0wtteYobXDeltynyLqdGYAJknkgIDkdp66hwzHIXGizx2cA8xzsHe7tcLSFGwkuACoK
 km+UUjMtUl6BfS4tJ4FIV93c6xWSy8nqjk7WXEejXon7FvgItEu8MNlwxYqcAFrnjVa0XenYXH3
 KPlGGpR9oL8zTSHFbdGjeBBoyRiIa2ClY6nOYQyclvH7aJdNWlGQvue2EbE4yV4xm1bC0sAoltb
 m8lpwTfIwvx+lsidArFCzAYWjVUsg+Hx5GsaKQ+fBUPxACv7bGktgr16EyZ5xCs5VbcUoxAZvGN
 s72Om/0Orb6he/ZIYDynB5469+lB/7B2m7oZDn/zsSwS6dpRGDD/lL2sAryA1ZDPVa2bCj8bUE+
 WsqlDxXX9HCMOF9Cdv6pStGfmLRR9tPA6HOUECCa7w8FHodXGhwRUKr6LCBtxNSlibC+aXx/cHj
 DmZfSuDCyTApjCdlz/A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 clxscore=1015 malwarescore=0 phishscore=0 adultscore=0
 suspectscore=0 impostorscore=0 priorityscore=1501 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150029
X-Spam-Status: No, score=-15.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Christophe,

The two tests, callx_tail_call_in_callee and callx_tail_call_in_caller, 
are failing on PPC32 because subprogram tail calls are not supported. 
The verifier rejects both with the generic error "mixing of tail_calls 
and bpf-to-bpf calls is not supported".

The main CALLX tests are passing, but these two tail-call tests are 
failing. Should we leave them unsupported on PPC32, or would you suggest 
doing anything else?

Here is the error log:


root@debian-powerpc:~# ./test_progs -t 
verifier_callx/callx_tail_call_in_callee
tester_init:PASS:tester_log_buf 0 nsec
process_subtest:PASS:obj_open_mem 0 nsec
process_subtest:PASS:specs_alloc 0 nsec
run_subtest:PASS:obj_open_mem 0 nsec
libbpf: prog 'callx_tail_call_in_callee': BPF program load failed: -EINVAL
libbpf: prog 'callx_tail_call_in_callee': failed to load: -EINVAL
libbpf: failed to load object 'verifier_callx'
run_subtest:PASS:unexpected_load_success 0 nsec
validate_msgs:FAIL:1014 expect_msg
VERIFIER LOG:
=============
0: R1=ctx() R10=fp0
; asm volatile ( @ verifier_callx.c:776
0: (18) r2 = 0x3                      ; R2=func()
2: (8d) callx r2
caller:
  R10=fp0
callee:
  frame1: R1=ctx() R2=func() R10=fp0
4: frame1: R1=ctx() R10=fp0
; asm volatile ( @ verifier_callx.c:760
4: (18) r2 = 0xc2d57500               ; frame1: 
R2=map_ptr(map=map_prog,ks=4,vs=4)
6: (b7) r3 = 0                        ; frame1: R3=0
7: (85) call bpf_tail_call#12
mixing of tail_calls and bpf-to-bpf calls is not supported
processed 5 insns (limit 1000000) max_states_per_insn 0 total_states 0 
peak_states 0 mark_read 0
=============
EXPECTED   SUBSTR: 'tail_calls are not allowed in functions called via 
callx'
#650/29  verifier_callx/callx_tail_call_in_callee:FAIL
#650     verifier_callx:FAIL
tester_init:PASS:tester_log_buf 0 nsec
process_subtest:PASS:obj_open_mem 0 nsec
process_subtest:PASS:specs_alloc 0 nsec
run_subtest:PASS:obj_open_mem 0 nsec
libbpf: prog 'callx_tail_call_in_callee': BPF program load failed: -EINVAL
libbpf: prog 'callx_tail_call_in_callee': failed to load: -EINVAL
libbpf: failed to load object 'verifier_callx'
run_subtest:PASS:unexpected_load_success 0 nsec
validate_msgs:FAIL:1014 expect_msg
VERIFIER LOG:
=============
0: R1=ctx() R10=fp0
; asm volatile ( @ verifier_callx.c:776
0: (18) r2 = 0x3                      ; R2=func()
2: (8d) callx r2
caller:
  R10=fp0
callee:
  frame1: R1=ctx() R2=func() R10=fp0
4: frame1: R1=ctx() R10=fp0
; asm volatile ( @ verifier_callx.c:760
4: (18) r2 = 0xc20f0a00               ; frame1: 
R2=map_ptr(map=map_prog,ks=4,vs=4)
6: (b7) r3 = 0                        ; frame1: R3=0
7: (85) call bpf_tail_call#12
mixing of tail_calls and bpf-to-bpf calls is not supported
processed 5 insns (limit 1000000) max_states_per_insn 0 total_states 0 
peak_states 0 mark_read 0
=============
EXPECTED   SUBSTR: 'tail_calls are not allowed in functions called via 
callx'
#651/29  verifier_callx/callx_tail_call_in_callee:FAIL
#651     verifier_callx:FAIL
#652     verifier_callx_rodata:OK
#653     verifier_callx_rodata:OK

All error logs:
tester_init:PASS:tester_log_buf 0 nsec
process_subtest:PASS:obj_open_mem 0 nsec
process_subtest:PASS:specs_alloc 0 nsec
run_subtest:PASS:obj_open_mem 0 nsec
libbpf: prog 'callx_tail_call_in_callee': BPF program load failed: -EINVAL
libbpf: prog 'callx_tail_call_in_callee': failed to load: -EINVAL
libbpf: failed to load object 'verifier_callx'
run_subtest:PASS:unexpected_load_success 0 nsec
validate_msgs:FAIL:1014 expect_msg
VERIFIER LOG:
=============
0: R1=ctx() R10=fp0
; asm volatile ( @ verifier_callx.c:776
0: (18) r2 = 0x3                      ; R2=func()
2: (8d) callx r2
caller:
  R10=fp0
callee:
  frame1: R1=ctx() R2=func() R10=fp0
4: frame1: R1=ctx() R10=fp0
; asm volatile ( @ verifier_callx.c:760
4: (18) r2 = 0xc2d57500               ; frame1: 
R2=map_ptr(map=map_prog,ks=4,vs=4)
6: (b7) r3 = 0                        ; frame1: R3=0
7: (85) call bpf_tail_call#12
mixing of tail_calls and bpf-to-bpf calls is not supported
processed 5 insns (limit 1000000) max_states_per_insn 0 total_states 0 
peak_states 0 mark_read 0
=============
EXPECTED   SUBSTR: 'tail_calls are not allowed in functions called via 
callx'
#650/29  verifier_callx/callx_tail_call_in_callee:FAIL
#650     verifier_callx:FAIL
tester_init:PASS:tester_log_buf 0 nsec
process_subtest:PASS:obj_open_mem 0 nsec
process_subtest:PASS:specs_alloc 0 nsec
run_subtest:PASS:obj_open_mem 0 nsec
libbpf: prog 'callx_tail_call_in_callee': BPF program load failed: -EINVAL
libbpf: prog 'callx_tail_call_in_callee': failed to load: -EINVAL
libbpf: failed to load object 'verifier_callx'
run_subtest:PASS:unexpected_load_success 0 nsec
validate_msgs:FAIL:1014 expect_msg
VERIFIER LOG:
=============
0: R1=ctx() R10=fp0
; asm volatile ( @ verifier_callx.c:776
0: (18) r2 = 0x3                      ; R2=func()
2: (8d) callx r2
caller:
  R10=fp0
callee:
  frame1: R1=ctx() R2=func() R10=fp0
4: frame1: R1=ctx() R10=fp0
; asm volatile ( @ verifier_callx.c:760
4: (18) r2 = 0xc20f0a00               ; frame1: 
R2=map_ptr(map=map_prog,ks=4,vs=4)
6: (b7) r3 = 0                        ; frame1: R3=0
7: (85) call bpf_tail_call#12
mixing of tail_calls and bpf-to-bpf calls is not supported
processed 5 insns (limit 1000000) max_states_per_insn 0 total_states 0 
peak_states 0 mark_read 0
=============
EXPECTED   SUBSTR: 'tail_calls are not allowed in functions called via 
callx'
#651/29  verifier_callx/callx_tail_call_in_callee:FAIL
#651     verifier_callx:FAIL
Summary: 2/0 PASSED, 0 SKIPPED, 2/2 FAILED
---------------------------------------------------------------
root@debian-powerpc:~# ./test_progs -t 
verifier_callx/callx_tail_call_in_caller
tester_init:PASS:tester_log_buf 0 nsec
process_subtest:PASS:obj_open_mem 0 nsec
process_subtest:PASS:specs_alloc 0 nsec
run_subtest:PASS:obj_open_mem 0 nsec
libbpf: prog 'callx_tail_call_in_caller': BPF program load failed: -EINVAL
libbpf: prog 'callx_tail_call_in_caller': failed to load: -EINVAL
libbpf: failed to load object 'verifier_callx'
run_subtest:FAIL:unexpected_load_failure unexpected error: -22 (errno 22)
VERIFIER LOG:
=============
0: R1=ctx() R10=fp0
; asm volatile ( @ verifier_callx.c:790
0: (bf) r6 = r1                       ; R1=ctx() R6=ctx()
1: (b7) r1 = 2                        ; R1=2
2: (18) r2 = 0xa                      ; R2=func()
4: (8d) callx r2
caller:
  R6=ctx() R10=fp0
callee:
  frame1: R1=2 R2=func() R10=fp0
13: frame1: R1=2 R10=fp0
; asm volatile ( @ verifier_callx.c:46
13: (bf) r0 = r1                      ; frame1: R0=2 R1=2
14: (07) r0 += 1                      ; frame1: R0=3
15: (95) exit
returning from callee:
  frame1: R0=3 R1=2 R10=fp0
to caller at 5:
  R0=3 R6=ctx() R10=fp0
; asm volatile ( @ verifier_callx.c:790
5: (bf) r7 = r0                       ; R0=3 R7=3
6: (bf) r1 = r6                       ; R1=ctx() R6=ctx()
7: (18) r2 = 0xc2d57200               ; R2=map_ptr(map=map_prog,ks=4,vs=4)
9: (b7) r3 = 0                        ; R3=0
10: (85) call bpf_tail_call#12
mixing of tail_calls and bpf-to-bpf calls is not supported
processed 12 insns (limit 1000000) max_states_per_insn 0 total_states 1 
peak_states 1 mark_read 0
=============
#650/30  verifier_callx/callx_tail_call_in_caller:FAIL
#650     verifier_callx:FAIL
tester_init:PASS:tester_log_buf 0 nsec
process_subtest:PASS:obj_open_mem 0 nsec
process_subtest:PASS:specs_alloc 0 nsec
run_subtest:PASS:obj_open_mem 0 nsec
libbpf: prog 'callx_tail_call_in_caller': BPF program load failed: -EINVAL
libbpf: prog 'callx_tail_call_in_caller': failed to load: -EINVAL
libbpf: failed to load object 'verifier_callx'
run_subtest:FAIL:unexpected_load_failure unexpected error: -22 (errno 22)
VERIFIER LOG:
=============
0: R1=ctx() R10=fp0
; asm volatile ( @ verifier_callx.c:790
0: (bf) r6 = r1                       ; R1=ctx() R6=ctx()
1: (b7) r1 = 2                        ; R1=2
2: (18) r2 = 0xa                      ; R2=func()
4: (8d) callx r2
caller:
  R6=ctx() R10=fp0
callee:
  frame1: R1=2 R2=func() R10=fp0
13: frame1: R1=2 R10=fp0
; asm volatile ( @ verifier_callx.c:46
13: (bf) r0 = r1                      ; frame1: R0=2 R1=2
14: (07) r0 += 1                      ; frame1: R0=3
15: (95) exit
returning from callee:
  frame1: R0=3 R1=2 R10=fp0
to caller at 5:
  R0=3 R6=ctx() R10=fp0
; asm volatile ( @ verifier_callx.c:790
5: (bf) r7 = r0                       ; R0=3 R7=3
6: (bf) r1 = r6                       ; R1=ctx() R6=ctx()
7: (18) r2 = 0xc2d57500               ; R2=map_ptr(map=map_prog,ks=4,vs=4)
9: (b7) r3 = 0                        ; R3=0
10: (85) call bpf_tail_call#12
mixing of tail_calls and bpf-to-bpf calls is not supported
processed 12 insns (limit 1000000) max_states_per_insn 0 total_states 1 
peak_states 1 mark_read 0
=============
#651/30  verifier_callx/callx_tail_call_in_caller:FAIL
#651     verifier_callx:FAIL
#652     verifier_callx_rodata:OK
#653     verifier_callx_rodata:OK

All error logs:
tester_init:PASS:tester_log_buf 0 nsec
process_subtest:PASS:obj_open_mem 0 nsec
process_subtest:PASS:specs_alloc 0 nsec
run_subtest:PASS:obj_open_mem 0 nsec
libbpf: prog 'callx_tail_call_in_caller': BPF program load failed: -EINVAL
libbpf: prog 'callx_tail_call_in_caller': failed to load: -EINVAL
libbpf: failed to load object 'verifier_callx'
run_subtest:FAIL:unexpected_load_failure unexpected error: -22 (errno 22)
VERIFIER LOG:
=============
0: R1=ctx() R10=fp0
; asm volatile ( @ verifier_callx.c:790
0: (bf) r6 = r1                       ; R1=ctx() R6=ctx()
1: (b7) r1 = 2                        ; R1=2
2: (18) r2 = 0xa                      ; R2=func()
4: (8d) callx r2
caller:
  R6=ctx() R10=fp0
callee:
  frame1: R1=2 R2=func() R10=fp0
13: frame1: R1=2 R10=fp0
; asm volatile ( @ verifier_callx.c:46
13: (bf) r0 = r1                      ; frame1: R0=2 R1=2
14: (07) r0 += 1                      ; frame1: R0=3
15: (95) exit
returning from callee:
  frame1: R0=3 R1=2 R10=fp0
to caller at 5:
  R0=3 R6=ctx() R10=fp0
; asm volatile ( @ verifier_callx.c:790
5: (bf) r7 = r0                       ; R0=3 R7=3
6: (bf) r1 = r6                       ; R1=ctx() R6=ctx()
7: (18) r2 = 0xc2d57200               ; R2=map_ptr(map=map_prog,ks=4,vs=4)
9: (b7) r3 = 0                        ; R3=0
10: (85) call bpf_tail_call#12
mixing of tail_calls and bpf-to-bpf calls is not supported
processed 12 insns (limit 1000000) max_states_per_insn 0 total_states 1 
peak_states 1 mark_read 0
=============
#650/30  verifier_callx/callx_tail_call_in_caller:FAIL
#650     verifier_callx:FAIL
tester_init:PASS:tester_log_buf 0 nsec
process_subtest:PASS:obj_open_mem 0 nsec
process_subtest:PASS:specs_alloc 0 nsec
run_subtest:PASS:obj_open_mem 0 nsec
libbpf: prog 'callx_tail_call_in_caller': BPF program load failed: -EINVAL
libbpf: prog 'callx_tail_call_in_caller': failed to load: -EINVAL
libbpf: failed to load object 'verifier_callx'
run_subtest:FAIL:unexpected_load_failure unexpected error: -22 (errno 22)
VERIFIER LOG:
=============
0: R1=ctx() R10=fp0
; asm volatile ( @ verifier_callx.c:790
0: (bf) r6 = r1                       ; R1=ctx() R6=ctx()
1: (b7) r1 = 2                        ; R1=2
2: (18) r2 = 0xa                      ; R2=func()
4: (8d) callx r2
caller:
  R6=ctx() R10=fp0
callee:
  frame1: R1=2 R2=func() R10=fp0
13: frame1: R1=2 R10=fp0
; asm volatile ( @ verifier_callx.c:46
13: (bf) r0 = r1                      ; frame1: R0=2 R1=2
14: (07) r0 += 1                      ; frame1: R0=3
15: (95) exit
returning from callee:
  frame1: R0=3 R1=2 R10=fp0
to caller at 5:
  R0=3 R6=ctx() R10=fp0
; asm volatile ( @ verifier_callx.c:790
5: (bf) r7 = r0                       ; R0=3 R7=3
6: (bf) r1 = r6                       ; R1=ctx() R6=ctx()
7: (18) r2 = 0xc2d57500               ; R2=map_ptr(map=map_prog,ks=4,vs=4)
9: (b7) r3 = 0                        ; R3=0
10: (85) call bpf_tail_call#12
mixing of tail_calls and bpf-to-bpf calls is not supported
processed 12 insns (limit 1000000) max_states_per_insn 0 total_states 1 
peak_states 1 mark_read 0
=============
#651/30  verifier_callx/callx_tail_call_in_caller:FAIL
#651     verifier_callx:FAIL
Summary: 2/0 PASSED, 0 SKIPPED, 2/2 FAILED


On 12/1/26 15:50, Christophe Leroy (CS GROUP) wrote:
>
>
> Le 30/11/2026 à 08:03, Shivani Nittor a écrit :
>> The BPF callx instruction allows indirect calls to BPF subprograms
>> through function pointers. Unlike direct calls, where the target
>> subprogram is known at JIT compilation time, callx requires the
>> target address to be obtained at runtime.
>>
>> Add callx instruction support to the PowerPC BPF JIT for PPC64
>> ELF ABI v2.
>>
>> Implement handling of BPF_CALL | BPF_X instructions by loading
>> the target register into the count register (CTR) using mtctr
>> and invoking the target subprogram using bctrl. Move the return
>> value from r3 into BPF_REG_0 after the call. Setting SEEN_FUNC
>> ensures the Link Register (LR) is preserved by the prologue and
>> epilogue.
>>
>> Add bpf_jit_supports_callx() in bpf_jit_comp.c to indicate that
>> CALLX is supported when CONFIG_PPC64_ELF_ABI_V2 is enabled.
>
> Can you also add support for PPC32:
>
> diff --git a/arch/powerpc/net/bpf_jit_comp.c 
> b/arch/powerpc/net/bpf_jit_comp.c
> index 233ea7472a15..c2bd925b21f0 100644
> --- a/arch/powerpc/net/bpf_jit_comp.c
> +++ b/arch/powerpc/net/bpf_jit_comp.c
> @@ -566,7 +566,7 @@ bool bpf_jit_supports_subprog_tailcalls(void)
>
>  bool bpf_jit_supports_callx(void)
>  {
> -    return IS_ENABLED(CONFIG_PPC64_ELF_ABI_V2);
> +    return IS_ENABLED(CONFIG_PPC64_ELF_ABI_V2) || 
> IS_ENABLED(CONFIG_PPC32);
>  }
>
>  bool bpf_jit_supports_timed_may_goto(void)
> diff --git a/arch/powerpc/net/bpf_jit_comp32.c 
> b/arch/powerpc/net/bpf_jit_comp32.c
> index f5b9441cf46a..2ec64a4e53e1 100644
> --- a/arch/powerpc/net/bpf_jit_comp32.c
> +++ b/arch/powerpc/net/bpf_jit_comp32.c
> @@ -1157,6 +1157,19 @@ int bpf_jit_build_body(struct bpf_prog *fp, u32 
> *image, u32 *fimage, struct code
>              /* else fall through to the epilogue */
>              break;
>
> +        /*
> +         * Indirect call to a BPF subprogram
> +         */
> +        case BPF_JMP | BPF_CALL | BPF_X:
> +            ctx->seen |= SEEN_FUNC;
> +
> +            EMIT(PPC_RAW_MTCTR(dst_reg));
> +            EMIT(PPC_RAW_BCTRL());
> +
> +            EMIT(PPC_RAW_MR(bpf_to_ppc(BPF_REG_0) - 1, _R3));
> +            EMIT(PPC_RAW_MR(bpf_to_ppc(BPF_REG_0), _R4));
> +            break;
> +
>          /*
>           * Call kernel helper or bpf function
>           */
>
>
>>
>> Signed-off-by: Shivani Nittor <shivani@linux.ibm.com>
>> ---
>>   arch/powerpc/net/bpf_jit_comp.c   |  5 +++++
>>   arch/powerpc/net/bpf_jit_comp64.c | 21 +++++++++++++++++++++
>>   2 files changed, 26 insertions(+)
>>
>> diff --git a/arch/powerpc/net/bpf_jit_comp.c 
>> b/arch/powerpc/net/bpf_jit_comp.c
>> index ce2966c52ac5..42762dc24198 100644
>> --- a/arch/powerpc/net/bpf_jit_comp.c
>> +++ b/arch/powerpc/net/bpf_jit_comp.c
>> @@ -564,6 +564,11 @@ bool bpf_jit_supports_subprog_tailcalls(void)
>>       return IS_ENABLED(CONFIG_PPC64);
>>   }
>>   +bool bpf_jit_supports_callx(void)
>> +{
>> +    return IS_ENABLED(CONFIG_PPC64_ELF_ABI_V2);
>> +}
>> +
>>   bool bpf_jit_supports_timed_may_goto(void)
>>   {
>>       return IS_ENABLED(CONFIG_PPC64);
>> diff --git a/arch/powerpc/net/bpf_jit_comp64.c 
>> b/arch/powerpc/net/bpf_jit_comp64.c
>> index c1e86fe0bd79..e5fda9cbb44b 100644
>> --- a/arch/powerpc/net/bpf_jit_comp64.c
>> +++ b/arch/powerpc/net/bpf_jit_comp64.c
>> @@ -1745,6 +1745,27 @@ int bpf_jit_build_body(struct bpf_prog *fp, 
>> u32 *image, u32 *fimage, struct code
>>               /* else fall through to the epilogue */
>>               break;
>>   +        /*
>> +         * Indirect call to a BPF subprogram
>> +         * Supported only on PPC64 ELF ABI v2 (gated via
>> +         * bpf_jit_supports_callx()).
>> +         *
>> +         * Note: The verifier guarantees that the target is a JITed BPF
>> +         * subprog, whose prologue does not depend on r12 (the ELFv2
>> +         * global entry point convention): r2 is reloaded from
>> +         * paca->kernel_toc, or isn't used with PCREL. So the target
>> +         * only needs to be in CTR, and r12 need not be set up.
>> +         */
>> +        case BPF_JMP | BPF_CALL | BPF_X:
>> +            ctx->seen |= SEEN_FUNC;
>> +
>> +            EMIT(PPC_RAW_MTCTR(dst_reg));
>> +            EMIT(PPC_RAW_BCTRL());
>> +
>> +            /* Move return value from r3 to BPF_REG_0 */
>> +            EMIT(PPC_RAW_MR(bpf_to_ppc(BPF_REG_0), _R3));
>> +            break;
>> +
>>           /*
>>            * Call kernel helper or bpf function
>>            */
>
-- 
Regards,
Shivani Nittor


