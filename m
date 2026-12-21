Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A30E3606A338
	for <linuxppc-dev@archiver.kernel.org>; Mon, 21 Dec 2026 13:52:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=U0db/cE6
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jtKSd6jNvz30Yb;
	Tue, 22 Dec 2026 00:52:17 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797861137;
	cv=none; b=jOM7IyCzjTwpKDKJ31cIRQeD8mppw8KnD+DC/D5grfB4ZellN7odguPwLlqFA9eUj2LbFr8DNyxOy5/xz+LFj7lZRrv5hiaPEOEQ7kKj4cGgprdXcf2xmPEjzEV7Oh3ZCY/FyvQ3jz4P18lnnFoaKr8sAvAcRj0105x8vzI8A8FRafIMjSszwc2PTl18VkiSBQGtaPJ2SJnGXgDcaJ/pQpvbgOLQSuAjPo0oiOARJcA5fH/F9LKZfg6zxjfTMo64ARptFnvEAM4aRzhsXvQB6OZ/Zv90L30CTKDpxn30tlZf8gUwjmUtGso2bgex6rZlGQpydUQD/IN0cNG3cAQAjA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797861137; c=relaxed/relaxed;
	bh=+bxWnmiLNC0j1m3i3An26kE1Aa3EyMztTC2fSyqSAuw=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type; b=Kgs0Wk3umqro7sdZVb4ZUsG0bcpXs7qKG0/i6f5JJ4bA9RdS3T6WMyglGvNcD6rjVQBBVUlGxa9KMRYAaolkMXcti5LPoLc5QxleOrVIVgJPOfyhSVaqY8DnGGifdW1ySqcXud5Nur8+Ql71hSy1ycCx7WFP17oaSDq0zAjrU2HBZBEABY/2wUD/ZQ9E8ytGegJIoJSfoxqWfHgwkuajFgY+NCEvuBCYTyH1qk+/+V6vlP2PsV79Hg4w9dcSgi0QWmYZN3ycbHH4rrFQz0tWzwzz4ExZ6/wslUCL19t/UP+jCADJdCUL5oZVda4sXSiv4SG54LGxK1Ymfb2ocvjd5Q==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=U0db/cE6; dkim-atps=neutral; spf=pass (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=sshegde@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=U0db/cE6;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=sshegde@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jtKSd1xj2z30Wh
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 22 Dec 2026 00:52:16 +1100 (AEDT)
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBUDwM1416986;
	Mon, 21 Dec 2026 13:52:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=+bxWnm
	iLNC0j1m3i3An26kE1Aa3EyMztTC2fSyqSAuw=; b=U0db/cE6kLALQ640ikPwmg
	T2i1iV00VR1zFx1aZE47WYryLnwS6Rbny+zRK8Zjif3bFGq8KL29GLvKVmxAEv3G
	ePa+8aYsIx4f3cdHHghoXcctcKidenqy6qrU89eIz1oQlYUMZk0sm8Oqv4Nq2f3L
	EpARq5ztMxwY4dPyoFbGdemXP/AT2xl5ipeISEMOMUeJ79wjA5vVEsGLTcN1mtXO
	MstsWO5JTgPpWsOqYCDB87gufnvtiysRuKGvcR+yUWSgz6unFyCZtUoIPiFAnqrq
	zli8LffKU9095SycZAP8UTWzITBCjaRHM8UiUs607grkXE8ryvGyXHqw0ZMhOiWA
	==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jnkusrttn-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 13:52:07 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBYLsH3214355;
	Mon, 21 Dec 2026 13:52:06 GMT
Received: from smtprelay04.fra02v.mail.ibm.com ([9.218.2.228])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jp48pw10k-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 13:52:06 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (smtpav02.fra02v.mail.ibm.com [10.20.54.101])
	by smtprelay04.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BLDq2LT10092876
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 21 Dec 2026 13:52:03 GMT
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id D4A292004B;
	Mon, 21 Dec 2026 13:52:02 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 7D36A20043;
	Mon, 21 Dec 2026 13:52:00 +0000 (GMT)
Received: from [9.39.19.157] (unknown [9.39.19.157])
	by smtpav02.fra02v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 21 Dec 2026 13:52:00 +0000 (GMT)
Message-ID: <2d628a4c-cada-40f9-b9a2-bfca6bae0d41@linux.ibm.com>
Date: Mon, 21 Dec 2026 19:21:59 +0530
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
Subject: Re: [PATCH v2] pseries/hotplug: Improve CPU lookup during DLPAR
 operations
To: Srikar Dronamraju <srikar@linux.ibm.com>
Cc: Ritesh Harjani <ritesh.list@gmail.com>, Nysal Jan <nysal@linux.ibm.com>,
        Samir Mulani <samir@linux.ibm.com>, linux-kernel@vger.kernel.org,
        linuxppc-dev <linuxppc-dev@lists.ozlabs.org>,
        Madhavan Srinivasan <maddy@linux.ibm.com>,
        Michael Ellerman <mpe@ellerman.id.au>,
        Nicholas Piggin <npiggin@gmail.com>,
        "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
References: <20261219023909.859278-2-srikar@linux.ibm.com>
From: Shrikanth Hegde <sshegde@linux.ibm.com>
Content-Language: en-US
In-Reply-To: <20261219023909.859278-2-srikar@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMSBTYWx0ZWRfX5T3nRR89oFLh
 88IVptrSPZk79Q34tdTonQCq0M6+maa5C7fmJ8q4Vxde/TXHPQBB+TF+EfyvLWzX45vLdlY4ovN
 j87yW9iAZWU3TvauNm7cLZAxoiERZ9OHW10y20C8RkWK79XyYtoP26tHM7qxNKFOqL0POG87usz
 7+rqVzgBn7LIUAodR4zWB5tC+gZH/B7U+tSKyzH1GHNJ8wfcHZ12UBXUehwxJv6gSZ3NqAQVppg
 1nrpJNBq0uS34pR+JXxpne94VpQ5fMPBov/hiFE4DvQV0Px2LSQWONTQ/xKsOwEquVJ2lNApTae
 8KLvhmwnox8K5xkD/m/eBYqfbdtR9lFd5kDZK3dLSvr1zaqHpLXxJQabup27N21S+nCWTIwVJoW
 Vmo8UrRazcyhdL+JF1dheKXY9ViE15eZIpLv15Hjl5XZdff4FLVL/KBsqvl69bvk74PIoD8UxRp
 JLOBMGEQisyLpaWY6kw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMSBTYWx0ZWRfX4pZInJbn42nt
 ycUSG1EXTezcKltoYqEjza2onlt6Xy+BmzZjW6jmIcqBJCpWMT+/Klb85kSb7FO3WMcjozCHLTv
 VqVRDmbt81dMRFV8hX/w9Fq9+PDCNdA=
X-Authority-Analysis: v=2.4 cv=U6oHnuru c=1 sm=1 tr=0 ts=6b292f08 cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=U7nrCbtTmkRpXpFmAIza:22 a=VwQbUJbxAAAA:8
 a=VnNF1IyMAAAA:8 a=6nTC0IXxyV4QDKumAGcA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: XidS9HyWfW0wQMGhj1TuWyqVCbT2Tar7
X-Proofpoint-GUID: JAAPtV3FU8GHE11M6db6nVO5rCgPk7ox
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 clxscore=1015 phishscore=0 adultscore=0
 malwarescore=0 spamscore=0 suspectscore=0 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210031
X-Spam-Status: No, score=-15.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Srikar,

On 12/19/26 8:09 AM, Srikar Dronamraju wrote:
> In pseries DLPAR CPU add and remove paths, finds the logical CPU
> corresponding to each interrupt server by walking cpu_present_mask.
> Currently, the lookup starts from the beginning of the mask for every
> thread.
> 
> Avoid repeatedly searching from the beginning of cpu_present_mask.
> Remember the previously matched CPU and use it as the starting point
> for the next lookup. Use for_each_cpu_wrap() so that the entire
> cpu_present_mask is still searched if necessary.
> 
> This reduces repeated traversal of cpu_present_mask while preserving
> the existing lookup semantics.
> 
> Also add few changes to maintain consistency like pr_warn instead of
> printk, check for nr_cpu_ids instead of num_possible_cpus(), return
> -EINVAL, if property not available.
> 
> Signed-off-by: Srikar Dronamraju <srikar@linux.ibm.com>
> ---
> Changes since v1:
> v1: http://lore.kernel.org/all/20261218054322.698886-2-srikar@linux.ibm.com
> - pseries_add_processor() now returns -EINVAL if property is not
>    available or or not enough length. (Shrikanth)
> - Use pr_warn instead of printk for consistency (Shrikanth)
> - Checks with nr_cpu_ids instead of num_possible_cpus() (Shrikanth)
> 
>   arch/powerpc/platforms/pseries/hotplug-cpu.c | 25 +++++++++++++-------
>   1 file changed, 17 insertions(+), 8 deletions(-)
> 
> diff --git a/arch/powerpc/platforms/pseries/hotplug-cpu.c b/arch/powerpc/platforms/pseries/hotplug-cpu.c
> index 640f52b799ab..7dd44acf9a26 100644
> --- a/arch/powerpc/platforms/pseries/hotplug-cpu.c
> +++ b/arch/powerpc/platforms/pseries/hotplug-cpu.c
> @@ -220,9 +220,11 @@ static int pseries_add_processor(struct device_node *np)
>   
>   	intserv = of_get_property(np, "ibm,ppc-interrupt-server#s", &len);
>   	if (!intserv)
> -		return 0;
> +		return -EINVAL;
>   
>   	nthreads = len / sizeof(u32);
> +	if (!nthreads)
> +		return -EINVAL;

The same check could be added in other three places.
While there I was suggesting, to keep the code bloat minimal.

if (!intserv || !nthreads)
	return -EINVAL;


Other than that, rest looks good to me.

Reviewed-by: Shrikanth Hegde <sshegde@linux.ibm.com>

