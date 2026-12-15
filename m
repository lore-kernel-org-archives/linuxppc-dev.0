Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 510AF606A31D
	for <linuxppc-dev@archiver.kernel.org>; Tue, 15 Dec 2026 04:56:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=rMT1z8os
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jpPsK4YqHz30Ng;
	Tue, 15 Dec 2026 15:56:37 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797310597;
	cv=none; b=VE2EBkeJfh/u/tA3femlPFkdM/pLw3cy2qp7XXJpWCsXomJP0t4uMjLbrmUL5l5VNzSafMSl8IU1sbYV2m4cR7xSFC8K5UdjLcMIaGhD+qynn00SOoWDKEjyQCvqNfvwgw2f1qlhJSuzxfyeftOGkvFjbMRFfwsq9yNbM1fAZuvzuOC4RQ8p9KuK03pZy1sFF9fiD9gUwbVfUhgStjsxskRbq1qVmEOmDmwgvild1+xSGapVoKGv7cUNnaoDZANhIBig+A57FTpHmaqsyE5S1O/UUwxQLgTivhQZut6zG9hOYE2hY8gpWp4imbPhjm4mT8Xt8roEktGFbL/R6ZLppw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797310597; c=relaxed/relaxed;
	bh=SKphM7f0TSkffXFAKIVeCWN3MJPpZiB9eQHfO/FtRb8=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type; b=LjOy7El/RQVgcqe/WoMqu7vTDknHM8leaAoWuRps43RYhyiTbZfduDIVtvY7rDWpD17I5k09OscZ3dtyGtqkW1V1fVy40jy1FXgjf6tsYKnFKpQprg0/FvtQQA6M/tB+eKQvLjchQpAzBcsTnfs4n1EZDDJTtDsSmoE0moi6ld9xQhxvJ9BaUBbBqsDiOpmXLK9Hl5VpEzQOCoCZDkeiyeF/lDltdoG1LDcRVhlyftzs2kjTSG7ietBKgfp8UnRicM5Fwrv5VWuyE+VnXkozu3wH2rMAOLrOu6oLUIzMjTMWqlKBJ+xjelDnUgVLJx3rzL/hpoZNpOxdwp+Rt+Zocw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=rMT1z8os; dkim-atps=neutral; spf=pass (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=nnmlinux@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=rMT1z8os;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=nnmlinux@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jpPsJ0Yrmz30Qv
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 15 Dec 2026 15:56:35 +1100 (AEDT)
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF3UQnu3546745;
	Tue, 15 Dec 2026 04:56:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=SKphM7
	f0TSkffXFAKIVeCWN3MJPpZiB9eQHfO/FtRb8=; b=rMT1z8osG86VLAGeeQgOOB
	Lz3V/StaFCSAPqZBL/NJPZkw7mifiMUq2tYUYb0A2SUXMCXTNZFzvu2hX6b4Ildh
	C5RPaukvh5XFL4GChTc1pVaFWywdwHg4lNFg5VO5Mtk3EeNzdNfADOCPSAGyCvcB
	55eEZx9vWhKS9g6yv5Od8dcTosCk4LzblhUd2PLMSj9eRNowBUHUR/F5SDxH7j8v
	u2ym8+a7oH6KMSvLsul8ejXyouDzwY1XBPeAuIZXd35dWrFBs8afylIqtzMOjx3g
	gVng/ji5+bpKkt9rxq5PhJ+9u4ZxFjHeWlUwkfOKr1k2dfUA2FrSaZlGa6eLS44w
	==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgygmd1x1-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 04:56:23 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF3JHr61140803;
	Tue, 15 Dec 2026 04:56:23 GMT
Received: from smtprelay05.wdc07v.mail.ibm.com ([172.16.1.72])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jhgyvg3r3-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 04:56:23 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay05.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BF4uL8b49152340
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 15 Dec 2026 04:56:22 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 93E3958064;
	Tue, 15 Dec 2026 04:56:21 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 9974F58052;
	Tue, 15 Dec 2026 04:56:16 +0000 (GMT)
Received: from [9.123.0.66] (unknown [9.123.0.66])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Tue, 15 Dec 2026 04:56:16 +0000 (GMT)
Message-ID: <12867a06-756d-48d0-b3a9-3a3f4bd0f2fc@linux.ibm.com>
Date: Tue, 15 Dec 2026 10:26:15 +0530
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
Subject: Re: [PATCH v7 1/4] powerpc/rtas: Handle ibm,open-errinjct return
 format
To: Sourabh Jain <sourabhjain@linux.ibm.com>,
        Madhavan Srinivasan <maddy@linux.ibm.com>,
        "Oliver O'Halloran" <oohall@gmail.com>,
        Timothy Pearson <tpearson@raptorengineering.com>,
        Alex Williamson <alex@shazbot.org>
Cc: Michael Ellerman <mpe@ellerman.id.au>,
        Nicholas Piggin
 <npiggin@gmail.com>,
        Christophe Leroy <chleroy@kernel.org>,
        Ritesh Harjani <ritesh.list@gmail.com>,
        Shrikanth Hegde <sshegde@linux.ibm.com>, linuxppc-dev@lists.ozlabs.org,
        linux-kernel@vger.kernel.org, kvm@vger.kernel.org, sbhat@linux.ibm.com,
        harshpb@linux.ibm.com
References: <20261123102237.95860-6-nnmlinux@linux.ibm.com>
 <20261123102237.95860-7-nnmlinux@linux.ibm.com>
 <86778b05-d5e6-490f-a627-5da925799491@linux.ibm.com>
Content-Language: en-US
From: Narayana Murty N <nnmlinux@linux.ibm.com>
In-Reply-To: <86778b05-d5e6-490f-a627-5da925799491@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Authority-Analysis: v=2.4 cv=etlKXYpX c=1 sm=1 tr=0 ts=6b20c878 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=1mVJ_uiqAAAA:8
 a=VnNF1IyMAAAA:8 a=QhHtQOMjjckTRDLuB5wA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=O8hF6Hzn-FEA:10 a=h67g7WpEjx8dfGT80pje:22
X-Proofpoint-ORIG-GUID: lGAEG1hm1iAeecwpZiHQtcx7N4z4Sr2H
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAxNyBTYWx0ZWRfX35cL5O5K8a2r
 Nxc9N6HIMKBkV4v1fsh1+VHJsVLg8q0VoOxV/lWkFsbUVBqrGYSQJdlu4YhJDgvKLr8e3BHXswk
 6Rqu7W1Yyyw3QJ58hN182QqGLY4oBWo=
X-Proofpoint-GUID: 9rDvMe6a9k745sercmsik-5226b54KE5
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAxNyBTYWx0ZWRfXwgWDPgPPl7Xn
 0XgZwBEBKZyyWtrKmYPekSi43Mddi7MdxogOz6AHqKJffL1cTqDXAWm+5PokM8nmGs9LeEIKha4
 G/svzdJtoNp4rTKaP6xF82Ot41oUIar31TXzoj9oK2YjO0Hynxen2gMNoNgDMrnN3TGlf12RPb7
 qXPjDt7HDsxE66LJpg2jN2Ljp+UcupVrpgdwC/V5+Ry0dXZJZbwQunmWeqC2GwKylzciAlRGVPf
 9FfGKlEHn2vyn/BqdP7w4kdvrVHdkD9V1Y7/dLsrpAzDbOcjm/w2XhwOJKAwMIXCHhuZZx+OLqK
 w0xHx4sWCKtxwnqbOnVPYrHS6OKXIbqIaRQXz2kUxQhd47wbPvTWLc7w5h+W2A5343HjLu+MXf+
 Z7UVvsHg3nja8RH6LZJ1BfTm6g+112xqT6UEiPB9lPJhYfg4vsILC6YBcCcCzQuYFeNZ4svhxuF
 GqK4wB8Z9KqGwjej05Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 spamscore=0 malwarescore=0 bulkscore=0
 phishscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150017
X-Spam-Status: No, score=-15.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Sourabh,

Thanks for the detailed review.

On 12/12/26 7:30 PM, Sourabh Jain wrote:
> Hello Narayana,
> 
> On 23/11/26 15:52, Narayana Murty N wrote:
>> ibm,open-errinjct returns the session token in rets[0] and the status in
>> rets[1], unlike other RTAS functions, which return the status in rets[0].
>> rtas_call() would report the session token as the status and drop the
>> real status.
>>
>> Take the status from rets[1] for this function and return the session
>> token in outputs[0].  This needs exactly two return cells, so reject any
>> other count from kernel callers with -EINVAL and a one-time warning, and
>> document the exception in the rtas_call() kernel-doc.
>>
>> Give the rtas_output tracepoint the index of the status cell, so that it
>> reports rets[1] as the status and the session token as an additional
>> output for this function.  A call with no return cells reports status 0
> 
> Using 0 for an unknown status doesn't seem right to me. In both RTAS and
> the Linux kernel in general, 0 indicates success. Using 0 to represent an
> unknown RTAS return value feels counterintuitive. See my inline comment
> below to know more.
> 
> 
Agreed. The intention was to avoid accessing a nonexistent return
cell, but reporting zero in the tracepoint could incorrectly imply
that the RTAS call succeeded.

I'll use -EINVAL for an unavailable status in the tracepoint, while
retaining the existing rtas_call() return convention.
>> instead of reading a cell that does not exist.
>>
>> Ensure __fetch_rtas_last_error() and sys_rtas() initialize rtas_args.rets
>> to point into rtas_args.args[] after copying local arguments, preventing
>> tracepoint handlers from dereferencing uninitialized memory or reading
>> stale on-stack values.
> 
> IIUC, this issue can affect existing code regardless of the changes 
> introduced
> in this patch. I recommend fixing it in a separate patch.
> 
> I have a few comments on the changes below regarding the update to the
> args->rets pointer.
> 
Yes, this is independent of the ibm,open-errinjct return format
handling. I'll move the rets pointer corrections into a separate
preparatory patch and address the other instances mentioned below.
>>
>> sys_rtas() still copies the raw return cells to userspace.  It uses the
>> status from the right cell for hardware-error (-1) detection and, after
>> the lockdown check, rejects fewer than two return cells for this 
>> function.
>>
>> Link: https://files.openpower.foundation/s/XFgfMaqLMD5Bcm8
>> Signed-off-by: Narayana Murty N <nnmlinux@linux.ibm.com>
>> ---
>>   arch/powerpc/include/asm/trace.h | 26 +++++++---
>>   arch/powerpc/kernel/rtas.c       | 83 ++++++++++++++++++++++++++------
>>   2 files changed, 88 insertions(+), 21 deletions(-)
>>
>> diff --git a/arch/powerpc/include/asm/trace.h b/arch/powerpc/include/ 
>> asm/trace.h
>> index a7b69b25296b..d731f70aead7 100644
>> --- a/arch/powerpc/include/asm/trace.h
>> +++ b/arch/powerpc/include/asm/trace.h
>> @@ -146,25 +146,37 @@ TRACE_EVENT(rtas_input,
>>       )
>>   );
>> +/*
>> + * @status_idx is the index in rets[] of the status cell: 1 for
>> + * ibm,open-errinjct, which returns its session token in rets[0], and 
>> 0 for
>> + * every other function.  The remaining cells are reported as other 
>> outputs.
>> + */
>>   TRACE_EVENT(rtas_output,
>> -    TP_PROTO(struct rtas_args *rtas_args, const char *name),
>> +    TP_PROTO(struct rtas_args *rtas_args, const char *name,
>> +         unsigned int status_idx),
>> -    TP_ARGS(rtas_args, name),
>> +    TP_ARGS(rtas_args, name, status_idx),
>>       TP_STRUCT__entry(
>>           __field(__u32, nr_other)
>>           __field(__s32, status)
>>           __string(name, name)
>> -        __dynamic_array(__u32, other_outputs, be32_to_cpu(rtas_args- 
>> >nret) - 1)
>> +        __dynamic_array(__u32, other_outputs,
>> +                be32_to_cpu(rtas_args->nret) ?
>> +                be32_to_cpu(rtas_args->nret) - 1 : 0)
> 
> This underflow check is needed for the old code too. Can you make it a 
> separate patch
> in the series, before this one?
>
Agreed. I'll move the zero-return-cell handling into a separate
patch preceding the ibm,open-errinjct changes. >>       ),
>>       TP_fast_assign(
>> -        __entry->nr_other = be32_to_cpu(rtas_args->nret) - 1;
>> -        __entry->status = be32_to_cpu(rtas_args->rets[0]);
>> +        u32 nret = be32_to_cpu(rtas_args->nret);
>> +        u32 *other = __get_dynamic_array(other_outputs);
>> +        u32 i;
>> +
>> +        __entry->nr_other = nret ? nret - 1 : 0;
>> +        __entry->status = nret ? be32_to_cpu(rtas_args- 
>> >rets[status_idx]) : 0;
> 
> How about?
> __entry->status = status_idx < nret ? (s32)be32_to_cpu(rtas_args- 
>  >rets[status_idx]) : -EINVAL;
> 
> It handles two things:
> 1. Ensures that status is never read beyond valid nrets
> 2. Sets status to -EINVAL if, for some reason, there is no return cell
> 
> We can define RTAS_UNKNOWN_STATUS if you prefer not to use -EINVAL.
> 
The suggested check looks good to me. I'll use -EINVAL directly
and validate status_idx against nret before accessing the return
cell. I don't think a separate definition is necessary here.

>>           __assign_str(name);
>> -        be32_to_cpu_array(__get_dynamic_array(other_outputs),
>> -                  &rtas_args->rets[1], __entry->nr_other);
>> +        for (i = 0; i < __entry->nr_other; i++)
>> +            other[i] = be32_to_cpu(rtas_args->rets[i < status_idx ? 
>> i : i + 1]);
>>       ),
>>       TP_printk("%s status: %d, other outputs: %s", __get_str(name), 
>> __entry->status,
>> diff --git a/arch/powerpc/kernel/rtas.c b/arch/powerpc/kernel/rtas.c
>> index 8d81c1e7a8db..201be33d9bd3 100644
>> --- a/arch/powerpc/kernel/rtas.c
>> +++ b/arch/powerpc/kernel/rtas.c
>> @@ -693,6 +693,32 @@ static const struct rtas_function 
>> *rtas_token_to_function(s32 token)
>>   /* This is here deliberately so it's only used in this file */
>>   void enter_rtas(unsigned long);
>> +static inline bool rtas_token_is_open_errinjct(s32 token)
>> +{
>> +    return token == rtas_function_token(RTAS_FN_IBM_OPEN_ERRINJCT);
>> +}
>> +
>> +/*
>> + * Return the index of the status cell in rets[].  ibm,open-errinjct 
>> returns
>> + * the session token in rets[0] and the status in rets[1].  Every 
>> other RTAS
>> + * function returns the status in rets[0].
>> + */
>> +static unsigned int rtas_status_idx(s32 token, u32 nret)
>> +{
>> +    return (nret >= 2 && rtas_token_is_open_errinjct(token)) ? 1 : 0;
>> +}
> [...]
>> +
>> +/* Return the status of a completed call, or 0 if it has no return 
>> cells. */
>> +static int rtas_status_from_args(s32 token, struct rtas_args *args)
>> +{
>> +    u32 nret = be32_to_cpu(args->nret);
>> +
>> +    if (!nret)
>> +        return 0;
>> +
>> +    return be32_to_cpu(args->rets[rtas_status_idx(token, nret)]);
>> +}
>> +
>>   static void __do_enter_rtas(struct rtas_args *args)
>>   {
>>       enter_rtas(__pa(args));
>> @@ -719,7 +745,9 @@ static void __do_enter_rtas_trace(struct rtas_args 
>> *args)
>>       __do_enter_rtas(args);
>>       trace_rtas_ll_exit(args);
>> -    trace_rtas_output(args, func->name);
>> +    trace_rtas_output(args, func->name,
>> +              rtas_status_idx(be32_to_cpu(args->token),
>> +                      be32_to_cpu(args->nret)));
>>   }
>>   static void do_enter_rtas(struct rtas_args *args)
>> @@ -1034,6 +1062,7 @@ static char *__fetch_rtas_last_error(char *altbuf)
>>       save_args = rtas_args;
>>       rtas_args = err_args;
>> +    rtas_args.rets = &rtas_args.args[2];
>>       do_enter_rtas(&rtas_args);
> [...]
>> @@ -1122,20 +1151,28 @@ static bool token_is_restricted_errinjct(s32 
>> token)
>>    * @token: Identifies the function being invoked.
>>    * @nargs: Number of input parameters. Does not include token.
>>    * @nret: Number of output parameters, including the call status.
>> - * @outputs: Array of @nret output words.
>> + * @outputs: Array of @nret - 1 output words, or NULL.
>>    * @....: List of @nargs input parameters.
>>    *
>>    * Invokes the RTAS function indicated by @token, which the caller
>>    * should obtain via rtas_function_token().
>>    *
>>    * The @nargs and @nret arguments must match the number of input and
>> - * output parameters specified for the RTAS function.
>> + * output parameters specified for the RTAS function.  @nret includes 
>> the
>> + * status cell, so @outputs normally receives the remaining @nret - 1
>> + * return cells.
>>    *
>> - * rtas_call() returns RTAS status codes, not conventional Linux errno
>> - * values. Callers must translate any failure to an appropriate errno
>> - * in syscall context. Most callers of RTAS functions that can return
>> - * -2 or 990x should use rtas_busy_delay() to correctly handle those
>> - * statuses before calling again.
>> + * ibm,open-errinjct is the exception: it returns its status in rets[1]
>> + * and a session token in rets[0].  rtas_call() still returns the 
>> status,
>> + * and @outputs[0] receives the session token.  @nret must be 2 for this
>> + * function; any other value fails with -EINVAL, a Linux errno rather
>> + * than an RTAS status, without calling RTAS.
>> + *
>> + * Apart from that case, rtas_call() returns RTAS status codes, not
>> + * conventional Linux errno values. Callers must translate any 
>> failure to
>> + * an appropriate errno in syscall context. Most callers of RTAS 
>> functions
>> + * that can return -2 or 990x should use rtas_busy_delay() to correctly
>> + * handle those statuses before calling again.
>>    *
>>    * The return value descriptions are adapted from 7.2.8 [RTAS] Return
>>    * Codes of the PAPR and CHRP specifications.
>> @@ -1198,6 +1235,12 @@ int rtas_call(int token, int nargs, int nret, 
>> int *outputs, ...)
>>               return -1;
>>       }
>> +    if (rtas_token_is_open_errinjct(token) && nret != 2) {
> 
> IINM, in v6, the check was nret < 2. What is the rationale for making 
> the check stricter?
> 
> I also don't see this change mentioned in the changelog.
> 
The intention behind the stricter check was to enforce the two
return cells specified by PAPR for ibm,open-errinjct: the session
token in rets[0] and the status in rets[1].

However, the original check in v6 is sufficient to ensure that
rets[1] can be accessed safely. There is no particular need to
introduce stricter validation as part of this series.

I'll restore the nret < 2 check in rtas_call() and update the
kernel-doc, commit message and changelog accordingly.

> 
>> +        WARN_ONCE(1, "rtas: ibm,open-errinjct requires exactly two 
>> return cells (got %d)\n",
>> +              nret);
>> +        return -EINVAL;
>> +    }
>> +
>>       if ((mfmsr() & (MSR_IR|MSR_DR)) != (MSR_IR|MSR_DR)) {
>>           WARN_ON_ONCE(1);
>>           return -1;
>> @@ -1215,13 +1258,20 @@ int rtas_call(int token, int nargs, int nret, 
>> int *outputs, ...)
>>       /* A -1 return code indicates that the last command couldn't
>>          be completed due to a hardware error. */
>> -    if (be32_to_cpu(args->rets[0]) == -1)
>> +    if (rtas_status_from_args(token, args) == -1)
>>           buff_copy = __fetch_rtas_last_error(NULL);
>> -    if (nret > 1 && outputs != NULL)
>> -        for (i = 0; i < nret-1; ++i)
>> -            outputs[i] = be32_to_cpu(args->rets[i + 1]);
>> -    ret = (nret > 0) ? be32_to_cpu(args->rets[0]) : 0;
>> +    if (rtas_token_is_open_errinjct(token)) {
>> +        /* nret is 2: rets[0] is the session token, rets[1] the 
>> status. */
>> +        if (outputs)
>> +            outputs[0] = be32_to_cpu(args->rets[0]);
>> +        ret = be32_to_cpu(args->rets[1]);
>> +    } else {
>> +        if (nret > 1 && outputs != NULL)
>> +            for (i = 0; i < nret-1; ++i)
>> +                outputs[i] = be32_to_cpu(args->rets[i + 1]);
>> +        ret = (nret > 0) ? be32_to_cpu(args->rets[0]) : 0;
>> +    }
>>       lockdep_unpin_lock(&rtas_lock, cookie);
>>       raw_spin_unlock_irqrestore(&rtas_lock, flags);
>> @@ -1904,6 +1954,10 @@ SYSCALL_DEFINE1(rtas, struct rtas_args __user 
>> *, uargs)
>>               return err;
>>       }
>> +    /* ibm,open-errinjct needs rets[1] for its status. */
>> +    if (rtas_token_is_open_errinjct(token) && nret < 2)
> 
> Here, the check is < 2, which makes it inconsistent.
> 
Right. Restoring the v6 check in rtas_call() will also make the
validation consistent with sys_rtas().

>> +        return -EINVAL;
>> +
>>       /* Need to handle ibm,suspend_me call specially */
>>       if (token == rtas_function_token(RTAS_FN_IBM_SUSPEND_ME)) {
>> @@ -1939,12 +1993,13 @@ SYSCALL_DEFINE1(rtas, struct rtas_args __user 
>> *, uargs)
>>       cookie = lockdep_pin_lock(&rtas_lock);
>>       rtas_args = args;
>> +    rtas_args.rets = &rtas_args.args[nargs];
> 
> This updates the rets pointer to point to the args buffer in the global 
> rtas_args
> variable. Otherwise, the tracepoint will access args.rets instead.
> 
> However, a similar update is needed when rtas_args is copied back to args.
> See the code below.
> 
>>       do_enter_rtas(&rtas_args);
>>       args = rtas_args;
> 
> Now, args.rets points to the args buffer of rtas_args rather than its 
> own buffer.
> Although I don't see any potential issues for now, this could cause 
> problems in the future
> if someone accesses args.rets without realizing that it points to the 
> rtas_args buffer.
> 
> Let's fix this to avoid potential issues.
> 
Good point. The structure assignment copies the rets pointer
without updating it to reference the destination's args buffer.

I'll also update args.rets after copying rtas_args back to args,
so that both structures reference their respective argument
buffers.
> A similar problem exists with __fetch_rtas_last_error() involving 
> rtas_args and err_args.
> Please fix that as well.
> 

Agreed. I'll review the save and restore sequence in
__fetch_rtas_last_error() and make the corresponding pointer
corrections in the same preparatory patch.

I'll address these comments in v8, keeping the independent RTAS
fixes separate from the ibm,open-errinjct return format handling.

Thanks,
Narayana Murty.
> Thanks,
> Sourabh Jain
> 
>>       /* A -1 return code indicates that the last command couldn't
>>          be completed due to a hardware error. */
>> -    if (be32_to_cpu(args.rets[0]) == -1)
>> +    if (rtas_status_from_args(token, &args) == -1)
>>           errbuf = __fetch_rtas_last_error(buff_copy);
>>       lockdep_unpin_lock(&rtas_lock, cookie);
> 


