Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A455606A31A
	for <linuxppc-dev@archiver.kernel.org>; Sat, 12 Dec 2026 14:00:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Y7JsNFvM
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jmp4Y5k5Tz3bll;
	Sun, 13 Dec 2026 01:00:45 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797084045;
	cv=none; b=MX3hSvP8hIeAvYueGE4bY7L9wjgdBGOtj7RqdY8mpM/PfTmoTisNgrR2su51JzVbeJWNYPv/wX2uajUmMdtVrhsXnXMqMaPeqOGkUc+y1Oc/5LjWKVwIhCFvs9ALH4WhoNFQ86pSgyzETXUucexTPytJvwmy7HOqPopFhWC4tlxm3MddEa6pUZCdgYzL6e3lmR+wrckYD3A/dtnV4BrVvxYTNB/Kfy6FcCq7dmlitKVREgEVz87clSOTveLM/opcmIj9GwuLI3D3rYc9HVeG6TOf4nn5IF86+fCGdLtdO77w7WI8oXL6ApMRjfLnMIsBCoh29BZ7lAXcgFzAvh7Vdw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797084045; c=relaxed/relaxed;
	bh=Y59Hs6sq7bgUKsxJjT+AFThiq36iwoUB7XeqAD2pldQ=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type; b=McLEuAxp5eZtmZB4lWbCLH0VWK3RbLpkj5GWVy9MJPR0X26lrxhF1YRpWm5LgNSrnFR457+E6Ye5fv2Uv9RzkoMdsxDn9IKFvVQibwiN81zbZKYeYykGxu+JiY279hbUVZP9CTaYGgyBnYeVHO09vWw5ZA5cC/qu7QJzb8EqzL5Yxp6z6YD1M22Hpg+qbJGkFzhKb9hL9MMoh6kXjiJz4DAiC7vEETJg2P5ETJLkR/+yr3gC1WHBCqYi/qTdazIVclGt1aZxkDVTXknsTigaGLrKJ6RyZCe8QHtzZ+GRCq3LnBovYls9KnuROMs359BOdr4eo025Z/9AOZUWsicPKA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Y7JsNFvM; dkim-atps=neutral; spf=pass (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=sourabhjain@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Y7JsNFvM;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=sourabhjain@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jmp4X0pyHz3bkb
	for <linuxppc-dev@lists.ozlabs.org>; Sun, 13 Dec 2026 01:00:43 +1100 (AEDT)
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BC4iEWV2051122;
	Sat, 12 Dec 2026 14:00:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=Y59Hs6
	sq7bgUKsxJjT+AFThiq36iwoUB7XeqAD2pldQ=; b=Y7JsNFvMLAT3/YCiHu7xRI
	Df6XEi1TA+NqYPy/v8l/8OummF4B73f6eQ0S1xxA5ZtdUa+Np6TYeF/R/YkWKXKV
	uiUd63oB2wObEknFTfZA3UwlC+PWwK4RYY5dmS5VYojw+51OKwLGiHWtEqn8oD/I
	qYW2uaVNx71G+o70eIN2oWxBG32mfcVDAor7wNF2xG5YGIxKGW0Z8Sbxew+r5HoE
	ZgYqQjdN5BbvVlJrfJtTsgEfLRKwA3ukTW6K4Jn7uajFfeZqPUX6SJuUFALgxBSN
	obFRrfBwNaJLeIwN7c8Qq/4KcvrVkiBcUlz31YQbcqFn2jgEZbIvsH3lMz0dF16w
	==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgygf9jcm-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Sat, 12 Dec 2026 14:00:23 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCAMhiG1571309;
	Sat, 12 Dec 2026 14:00:23 GMT
Received: from smtprelay04.dal12v.mail.ibm.com ([172.16.1.6])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jgynw9nsd-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Sat, 12 Dec 2026 14:00:23 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (smtpav02.dal12v.mail.ibm.com [10.241.53.101])
	by smtprelay04.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BCE0MFE8585892
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Sat, 12 Dec 2026 14:00:22 GMT
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 1D7C058062;
	Sat, 12 Dec 2026 14:00:22 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 0AF0C58051;
	Sat, 12 Dec 2026 14:00:14 +0000 (GMT)
Received: from [9.43.58.98] (unknown [9.43.58.98])
	by smtpav02.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Sat, 12 Dec 2026 14:00:13 +0000 (GMT)
Message-ID: <86778b05-d5e6-490f-a627-5da925799491@linux.ibm.com>
Date: Sat, 12 Dec 2026 19:30:11 +0530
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
To: Narayana Murty N <nnmlinux@linux.ibm.com>,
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
Content-Language: en-US
From: Sourabh Jain <sourabhjain@linux.ibm.com>
In-Reply-To: <20261123102237.95860-7-nnmlinux@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-ORIG-GUID: FfeFBoaOXcSC44IsyB2oVhMoI7E7F_Us
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA1NSBTYWx0ZWRfXy+VNWoCvpztp
 f+vppKTEWDAyDk/WfEqj7Y4jer+g7PyP2OC8MQ2UA5g8VrCiXtC34vDGMLYRWOEEwW19hg9roMO
 ZXg7zMBp3A4+inL1VEu3oXKPs3f9XsU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA1NSBTYWx0ZWRfX9AK+T2xkKULB
 FjG6iD/Jcw6Pk9ssohYnwAen5vsTTdgdLyz93Qbv8MMyTpZ1XJQV2XdOErdS3SwZYRcBvL6sAXr
 JQ6ABxgWAA22sP/ZvlRzmBWnIEvV+vblyiYy+mz2y/xFSe0kzqq+Z0xsoG/TE4mUeByvsRJx4kD
 UgofGnX+IkU4UCPsgJJr3nnasfo0Kvof+V9gD0GngqAU1Hb187//81ECHMlBj5hSo1bPCEBYHfk
 Kmh4EkAJIoJoGlh3jfFCzgdSOQn0YAJw+a/Te0lswvN2Dqmq0omw2hDZEKV56OAKuKrEJ9jMJCm
 mHaD7z1Kagttn1Vzjyzjq+yqUKAHAuRbTzE5G7R5KaLnl8Scjz198Y+nut+ZUG0AWiTKU+Doc3w
 PucP4oBX8uhAI4GCr/8gi+8V8BitYpy/IzE/itkcfEejuwooa8BPt5OP9R+/fwla8AQqEN6Xmwg
 tUFXcEvBJ3JHDp7s2Og==
X-Authority-Analysis: v=2.4 cv=PdVqFShd c=1 sm=1 tr=0 ts=6b1d5378 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=V8glGbnc2Ofi9Qvn3v5h:22 a=1mVJ_uiqAAAA:8
 a=VnNF1IyMAAAA:8 a=u1Xa6Wp0dTSNboGQlxwA:9 a=QEXdDO2ut3YA:10 a=O8hF6Hzn-FEA:10
 a=h67g7WpEjx8dfGT80pje:22
X-Proofpoint-GUID: -lXq5ufK9ojvSR4qtkGiceqzYFUFj1UP
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 malwarescore=0 priorityscore=1501 spamscore=0
 lowpriorityscore=0 suspectscore=0 clxscore=1015 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612120055
X-Spam-Status: No, score=-15.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello Narayana,

On 23/11/26 15:52, Narayana Murty N wrote:
> ibm,open-errinjct returns the session token in rets[0] and the status in
> rets[1], unlike other RTAS functions, which return the status in rets[0].
> rtas_call() would report the session token as the status and drop the
> real status.
>
> Take the status from rets[1] for this function and return the session
> token in outputs[0].  This needs exactly two return cells, so reject any
> other count from kernel callers with -EINVAL and a one-time warning, and
> document the exception in the rtas_call() kernel-doc.
>
> Give the rtas_output tracepoint the index of the status cell, so that it
> reports rets[1] as the status and the session token as an additional
> output for this function.  A call with no return cells reports status 0

Using 0 for an unknown status doesn't seem right to me. In both RTAS and
the Linux kernel in general, 0 indicates success. Using 0 to represent an
unknown RTAS return value feels counterintuitive. See my inline comment
below to know more.


> instead of reading a cell that does not exist.
>
> Ensure __fetch_rtas_last_error() and sys_rtas() initialize rtas_args.rets
> to point into rtas_args.args[] after copying local arguments, preventing
> tracepoint handlers from dereferencing uninitialized memory or reading
> stale on-stack values.

IIUC, this issue can affect existing code regardless of the changes 
introduced
in this patch. I recommend fixing it in a separate patch.

I have a few comments on the changes below regarding the update to the
args->rets pointer.

>
> sys_rtas() still copies the raw return cells to userspace.  It uses the
> status from the right cell for hardware-error (-1) detection and, after
> the lockdown check, rejects fewer than two return cells for this function.
>
> Link: https://files.openpower.foundation/s/XFgfMaqLMD5Bcm8
> Signed-off-by: Narayana Murty N <nnmlinux@linux.ibm.com>
> ---
>   arch/powerpc/include/asm/trace.h | 26 +++++++---
>   arch/powerpc/kernel/rtas.c       | 83 ++++++++++++++++++++++++++------
>   2 files changed, 88 insertions(+), 21 deletions(-)
>
> diff --git a/arch/powerpc/include/asm/trace.h b/arch/powerpc/include/asm/trace.h
> index a7b69b25296b..d731f70aead7 100644
> --- a/arch/powerpc/include/asm/trace.h
> +++ b/arch/powerpc/include/asm/trace.h
> @@ -146,25 +146,37 @@ TRACE_EVENT(rtas_input,
>   	)
>   );
>   
> +/*
> + * @status_idx is the index in rets[] of the status cell: 1 for
> + * ibm,open-errinjct, which returns its session token in rets[0], and 0 for
> + * every other function.  The remaining cells are reported as other outputs.
> + */
>   TRACE_EVENT(rtas_output,
>   
> -	TP_PROTO(struct rtas_args *rtas_args, const char *name),
> +	TP_PROTO(struct rtas_args *rtas_args, const char *name,
> +		 unsigned int status_idx),
>   
> -	TP_ARGS(rtas_args, name),
> +	TP_ARGS(rtas_args, name, status_idx),
>   
>   	TP_STRUCT__entry(
>   		__field(__u32, nr_other)
>   		__field(__s32, status)
>   		__string(name, name)
> -		__dynamic_array(__u32, other_outputs, be32_to_cpu(rtas_args->nret) - 1)
> +		__dynamic_array(__u32, other_outputs,
> +				be32_to_cpu(rtas_args->nret) ?
> +				be32_to_cpu(rtas_args->nret) - 1 : 0)

This underflow check is needed for the old code too. Can you make it a 
separate patch
in the series, before this one?

>   	),
>   
>   	TP_fast_assign(
> -		__entry->nr_other = be32_to_cpu(rtas_args->nret) - 1;
> -		__entry->status = be32_to_cpu(rtas_args->rets[0]);
> +		u32 nret = be32_to_cpu(rtas_args->nret);
> +		u32 *other = __get_dynamic_array(other_outputs);
> +		u32 i;
> +
> +		__entry->nr_other = nret ? nret - 1 : 0;
> +		__entry->status = nret ? be32_to_cpu(rtas_args->rets[status_idx]) : 0;

How about?
__entry->status = status_idx < nret ? 
(s32)be32_to_cpu(rtas_args->rets[status_idx]) : -EINVAL;

It handles two things:
1. Ensures that status is never read beyond valid nrets
2. Sets status to -EINVAL if, for some reason, there is no return cell

We can define RTAS_UNKNOWN_STATUS if you prefer not to use -EINVAL.

>   		__assign_str(name);
> -		be32_to_cpu_array(__get_dynamic_array(other_outputs),
> -				  &rtas_args->rets[1], __entry->nr_other);
> +		for (i = 0; i < __entry->nr_other; i++)
> +			other[i] = be32_to_cpu(rtas_args->rets[i < status_idx ? i : i + 1]);
>   	),
>   
>   	TP_printk("%s status: %d, other outputs: %s", __get_str(name), __entry->status,
> diff --git a/arch/powerpc/kernel/rtas.c b/arch/powerpc/kernel/rtas.c
> index 8d81c1e7a8db..201be33d9bd3 100644
> --- a/arch/powerpc/kernel/rtas.c
> +++ b/arch/powerpc/kernel/rtas.c
> @@ -693,6 +693,32 @@ static const struct rtas_function *rtas_token_to_function(s32 token)
>   /* This is here deliberately so it's only used in this file */
>   void enter_rtas(unsigned long);
>   
> +static inline bool rtas_token_is_open_errinjct(s32 token)
> +{
> +	return token == rtas_function_token(RTAS_FN_IBM_OPEN_ERRINJCT);
> +}
> +
> +/*
> + * Return the index of the status cell in rets[].  ibm,open-errinjct returns
> + * the session token in rets[0] and the status in rets[1].  Every other RTAS
> + * function returns the status in rets[0].
> + */
> +static unsigned int rtas_status_idx(s32 token, u32 nret)
> +{
> +	return (nret >= 2 && rtas_token_is_open_errinjct(token)) ? 1 : 0;
> +}
[...]
> +
> +/* Return the status of a completed call, or 0 if it has no return cells. */
> +static int rtas_status_from_args(s32 token, struct rtas_args *args)
> +{
> +	u32 nret = be32_to_cpu(args->nret);
> +
> +	if (!nret)
> +		return 0;
> +
> +	return be32_to_cpu(args->rets[rtas_status_idx(token, nret)]);
> +}
> +
>   static void __do_enter_rtas(struct rtas_args *args)
>   {
>   	enter_rtas(__pa(args));
> @@ -719,7 +745,9 @@ static void __do_enter_rtas_trace(struct rtas_args *args)
>   	__do_enter_rtas(args);
>   
>   	trace_rtas_ll_exit(args);
> -	trace_rtas_output(args, func->name);
> +	trace_rtas_output(args, func->name,
> +			  rtas_status_idx(be32_to_cpu(args->token),
> +					  be32_to_cpu(args->nret)));
>   }
>   
>   static void do_enter_rtas(struct rtas_args *args)
> @@ -1034,6 +1062,7 @@ static char *__fetch_rtas_last_error(char *altbuf)
>   
>   	save_args = rtas_args;
>   	rtas_args = err_args;
> +	rtas_args.rets = &rtas_args.args[2];
>   
>   	do_enter_rtas(&rtas_args);
[...]
>   
> @@ -1122,20 +1151,28 @@ static bool token_is_restricted_errinjct(s32 token)
>    * @token: Identifies the function being invoked.
>    * @nargs: Number of input parameters. Does not include token.
>    * @nret: Number of output parameters, including the call status.
> - * @outputs: Array of @nret output words.
> + * @outputs: Array of @nret - 1 output words, or NULL.
>    * @....: List of @nargs input parameters.
>    *
>    * Invokes the RTAS function indicated by @token, which the caller
>    * should obtain via rtas_function_token().
>    *
>    * The @nargs and @nret arguments must match the number of input and
> - * output parameters specified for the RTAS function.
> + * output parameters specified for the RTAS function.  @nret includes the
> + * status cell, so @outputs normally receives the remaining @nret - 1
> + * return cells.
>    *
> - * rtas_call() returns RTAS status codes, not conventional Linux errno
> - * values. Callers must translate any failure to an appropriate errno
> - * in syscall context. Most callers of RTAS functions that can return
> - * -2 or 990x should use rtas_busy_delay() to correctly handle those
> - * statuses before calling again.
> + * ibm,open-errinjct is the exception: it returns its status in rets[1]
> + * and a session token in rets[0].  rtas_call() still returns the status,
> + * and @outputs[0] receives the session token.  @nret must be 2 for this
> + * function; any other value fails with -EINVAL, a Linux errno rather
> + * than an RTAS status, without calling RTAS.
> + *
> + * Apart from that case, rtas_call() returns RTAS status codes, not
> + * conventional Linux errno values. Callers must translate any failure to
> + * an appropriate errno in syscall context. Most callers of RTAS functions
> + * that can return -2 or 990x should use rtas_busy_delay() to correctly
> + * handle those statuses before calling again.
>    *
>    * The return value descriptions are adapted from 7.2.8 [RTAS] Return
>    * Codes of the PAPR and CHRP specifications.
> @@ -1198,6 +1235,12 @@ int rtas_call(int token, int nargs, int nret, int *outputs, ...)
>   			return -1;
>   	}
>   
> +	if (rtas_token_is_open_errinjct(token) && nret != 2) {

IINM, in v6, the check was nret < 2. What is the rationale for making 
the check stricter?

I also don't see this change mentioned in the changelog.


> +		WARN_ONCE(1, "rtas: ibm,open-errinjct requires exactly two return cells (got %d)\n",
> +			  nret);
> +		return -EINVAL;
> +	}
> +
>   	if ((mfmsr() & (MSR_IR|MSR_DR)) != (MSR_IR|MSR_DR)) {
>   		WARN_ON_ONCE(1);
>   		return -1;
> @@ -1215,13 +1258,20 @@ int rtas_call(int token, int nargs, int nret, int *outputs, ...)
>   
>   	/* A -1 return code indicates that the last command couldn't
>   	   be completed due to a hardware error. */
> -	if (be32_to_cpu(args->rets[0]) == -1)
> +	if (rtas_status_from_args(token, args) == -1)
>   		buff_copy = __fetch_rtas_last_error(NULL);
>   
> -	if (nret > 1 && outputs != NULL)
> -		for (i = 0; i < nret-1; ++i)
> -			outputs[i] = be32_to_cpu(args->rets[i + 1]);
> -	ret = (nret > 0) ? be32_to_cpu(args->rets[0]) : 0;
> +	if (rtas_token_is_open_errinjct(token)) {
> +		/* nret is 2: rets[0] is the session token, rets[1] the status. */
> +		if (outputs)
> +			outputs[0] = be32_to_cpu(args->rets[0]);
> +		ret = be32_to_cpu(args->rets[1]);
> +	} else {
> +		if (nret > 1 && outputs != NULL)
> +			for (i = 0; i < nret-1; ++i)
> +				outputs[i] = be32_to_cpu(args->rets[i + 1]);
> +		ret = (nret > 0) ? be32_to_cpu(args->rets[0]) : 0;
> +	}
>   
>   	lockdep_unpin_lock(&rtas_lock, cookie);
>   	raw_spin_unlock_irqrestore(&rtas_lock, flags);
> @@ -1904,6 +1954,10 @@ SYSCALL_DEFINE1(rtas, struct rtas_args __user *, uargs)
>   			return err;
>   	}
>   
> +	/* ibm,open-errinjct needs rets[1] for its status. */
> +	if (rtas_token_is_open_errinjct(token) && nret < 2)

Here, the check is < 2, which makes it inconsistent.

> +		return -EINVAL;
> +
>   	/* Need to handle ibm,suspend_me call specially */
>   	if (token == rtas_function_token(RTAS_FN_IBM_SUSPEND_ME)) {
>   
> @@ -1939,12 +1993,13 @@ SYSCALL_DEFINE1(rtas, struct rtas_args __user *, uargs)
>   	cookie = lockdep_pin_lock(&rtas_lock);
>   
>   	rtas_args = args;
> +	rtas_args.rets = &rtas_args.args[nargs];

This updates the rets pointer to point to the args buffer in the global 
rtas_args
variable. Otherwise, the tracepoint will access args.rets instead.

However, a similar update is needed when rtas_args is copied back to args.
See the code below.

>   	do_enter_rtas(&rtas_args);
>   	args = rtas_args;

Now, args.rets points to the args buffer of rtas_args rather than its 
own buffer.
Although I don't see any potential issues for now, this could cause 
problems in the future
if someone accesses args.rets without realizing that it points to the 
rtas_args buffer.

Let's fix this to avoid potential issues.

A similar problem exists with __fetch_rtas_last_error() involving 
rtas_args and err_args.
Please fix that as well.

Thanks,
Sourabh Jain

>   
>   	/* A -1 return code indicates that the last command couldn't
>   	   be completed due to a hardware error. */
> -	if (be32_to_cpu(args.rets[0]) == -1)
> +	if (rtas_status_from_args(token, &args) == -1)
>   		errbuf = __fetch_rtas_last_error(buff_copy);
>   
>   	lockdep_unpin_lock(&rtas_lock, cookie);


