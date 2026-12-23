Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92B11606A336
	for <linuxppc-dev@archiver.kernel.org>; Wed, 23 Dec 2026 12:16:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=UOkaRpyb
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jvWFf2M2Mz30FP;
	Wed, 23 Dec 2026 23:16:54 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798028214;
	cv=none; b=cIuKMNsUFEU+Eeiu8ZQ8Fum1++5v+1FIPG5yjf5LZjaIr28uOOdUvVjNkNUU+Nm5VCH0i5T9Ah4iJgtZTCtLVsCjNyqC9KYdxEZ4q8uKCLtEQqoGZG5oVKFaQx6+SAseTjygi4z4RFJSD761fdw839rNz9OSASulGRM0kLtgLt80luXAY1gO3quikKAbAJKuKHF4vCWNlai/w1SXhC07K5yp7ZQ6SIn7YZuR5xY18YhITT13eX5RgBOePiCl/a5BySnOYuObM/g0bxP3cHkuaQvsiGx2E/QtpxRFZXv1nJabBKtkm9jmpJz6J98t3S9APSiCoyLc7qfKDmBGZWUxqg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798028214; c=relaxed/relaxed;
	bh=9Wsn+TMOqO0FAJjdEKfUOMHNJQRm6vU7jr7xYteao3M=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=D5e91m7IchRlQO6gPlZnAQcxGATmG4sVa+I55j1a9DizamEDOlMs2pf+P6y+3/aoPzJwX6ZkOEls0iIttIcpVaJtZqPRFLUdJ0wTd0LlMGKbS+fAziGq1GKA1uqGopuj2hN3dzZrwMy0cpQ0cwGPtGCbboK103aw9jpoSc/NWqdmjIx4VcK17t/0MCoBsqH/AH+KV/RzHwjQjwatwUvFS2vtIQwk0/mR6pwhipfaUNpxnzmxc4Jd6I7cqSfLm5NbT+0Nf/YWYOj7fHxT2YoIb0Z6oQyIxMtS/IHGMkJe9D5ZEuP32BQ5xH24zKGrraG0XvHAk79ba4hFwvAXXJUwNA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=UOkaRpyb; dkim-atps=neutral; spf=pass (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=srikar@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=UOkaRpyb;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=srikar@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jvWFd4rtHz30DY
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 23 Dec 2026 23:16:53 +1100 (AEDT)
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BNC4eFF3480269;
	Wed, 23 Dec 2026 12:16:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:reply-to:subject:to; s=pp1; bh=9Wsn+TMOqO0FAJjdEKfUO
	MHNJQRm6vU7jr7xYteao3M=; b=UOkaRpybCcloToXSV3seqrGnhEsSFC8Tnvcym
	tdKd2cI9rTHydojdkuPVuE154J9qNKR2DaNB9z/bXD4leB6UcUEFQKuuXZ+/gJc/
	0QYcFPqmZdidQ+45qdsWXbyOlmeq2H56pK0toVl2+vf6p8Gogruk7qHCxP/Tl9sJ
	DD+lPP4YCG1h6x80zNESj3GIBwVQbsY1SrbFDIIhlaeb5TlQnIOEfy78jyvkRNDN
	d+qCPMTIUzn8MHLUT+4zTxWrsKgubR6B2q3T3+J7ur1p64i5SGTSymiZIhXHwO0a
	0qLU027l12BR+sNchCIC9Y63EY8B+lORVYdwY5cDn6mypwfzw==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jqeefpdr2-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 23 Dec 2026 12:16:41 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BNC5QiM3376936;
	Wed, 23 Dec 2026 12:16:41 GMT
Received: from smtprelay01.wdc07v.mail.ibm.com ([172.16.1.68])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jp5rh49r0-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 23 Dec 2026 12:16:41 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (smtpav02.wdc07v.mail.ibm.com [10.39.53.229])
	by smtprelay01.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BNCGdip4916118
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 23 Dec 2026 12:16:39 GMT
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id C1F425805C;
	Wed, 23 Dec 2026 12:16:39 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id F210358059;
	Wed, 23 Dec 2026 12:16:35 +0000 (GMT)
Received: from linux.ibm.com (unknown [9.126.150.29])
	by smtpav02.wdc07v.mail.ibm.com (Postfix) with SMTP;
	Wed, 23 Dec 2026 12:16:35 +0000 (GMT)
Date: Wed, 23 Dec 2026 17:46:34 +0530
From: Srikar Dronamraju <srikar@linux.ibm.com>
To: Shrikanth Hegde <sshegde@linux.ibm.com>
Cc: powerpc-utils-devel@googlegroups.com, maddy@linux.ibm.com,
        linuxppc-dev@lists.ozlabs.org, christophe.leroy@csgroup.eu,
        linux-kernel@vger.kernel.org, ritesh.list@gmail.com, npiggin@gmail.com,
        mpe@ellerman.id.au
Subject: Re: [PATCH 02/11] powerpc/sysfs: Remove stale smt-snooze-delay=
Message-ID: <ayu7ogVezh2himKi@linux.ibm.com>
Reply-To: Srikar Dronamraju <srikar@linux.ibm.com>
References: <20261222133726.206675-1-sshegde@linux.ibm.com>
 <20261222133726.206675-3-sshegde@linux.ibm.com>
 <aytKJgV7NOx1e-_9@linux.ibm.com>
 <31ce3d2a-fa4f-432f-a454-acb87b9e155b@linux.ibm.com>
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
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
In-Reply-To: <31ce3d2a-fa4f-432f-a454-acb87b9e155b@linux.ibm.com>
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Authority-Analysis: v=2.4 cv=d9NgWhjE c=1 sm=1 tr=0 ts=6b2bbbaa cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=8nJEP1OIZ-IA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=U7nrCbtTmkRpXpFmAIza:22 a=VnNF1IyMAAAA:8
 a=P-emGNyU5yDf4u0OGGYA:9 a=wPNLvfGTeEIA:10
X-Proofpoint-ORIG-GUID: VPRhvfPqvzeG1kGQ10bUejn8-tn1oOsh
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDA0NSBTYWx0ZWRfXwRjXZneaJF0q
 3u4ikOPI1O4UhUbCV8xaDotIvRg08E/j5wBhqcEJTom5RSsIY9eqE6fgY8liBBUB/NbV78wFSuG
 xslzgRLNN4OUYgr18R+8m3Kwo+pdkVk2wkR/YY01LZBjf9lQhuBUcKgL4ycL+syV2kGLs9M0Evf
 5DH/NUemam7iQl+nAsLBu1pt4r5VRzR0DFJaAax+eYTBZ14y31ccgL7e2H4bmTzgGAJ+sUw6ZyM
 OdAbezv6n1mipQcjyvwE/mBsjKmwzJhYe2lqlizAKZS9Jz7NmUPRVPSAJZ6Awu+uN9SEROfkN0V
 zrcp/BnlS+Pkli1uHbUPP0BqFxH+2C8Zf3DpbFnfTxZjYpFgMMdp8fWWoBPHvpvzzRdDjJzKeRO
 bjYnzBNR63vyBbsrGCMucV73z3koD+/Ye2l6BBteGnwQzfu0MmqY37n8WsbI2C2t6z083oHjy46
 98QJ1ovMxQGoN1MhNFQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDA0NSBTYWx0ZWRfX9m4ZZejClwa+
 XNMUedvNtP31g3FUk5d0S/g/y1/TySjEMOgZ8z5JHWTfta11LEeJN03Xjh7pOboknIkJdijTojk
 3p2AcY2IO+7F1G7CefC4FrnM6mFRadg=
X-Proofpoint-GUID: 6lqrPsaQv3jAy9B89cwcQIHllEQI922d
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_04,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 adultscore=0 lowpriorityscore=0 phishscore=0
 suspectscore=0 priorityscore=1501 bulkscore=0 clxscore=1015 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230045
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

* Shrikanth Hegde <sshegde@linux.ibm.com> [2026-12-23 10:22:07]:

> 
> Let me cc power-utils mailing list too.
> 
> On 12/23/26 9:42 AM, Srikar Dronamraju wrote:
> > * Shrikanth Hegde <sshegde@linux.ibm.com> [2026-12-22 19:07:17]:
> > 
> > > The SMT snooze delay has not been functional since commit
> > > 3fa8cad82b94 ("powerpc/pseries/cpuidle: smt-snooze-delay cleanup").
> > > 
> > > The sysfs attribute currently returns a fixed value of 100 on reads
> > > and ignores writes, while the kernel command-line parameter has no
> > > effect.
> > > 
> > > power-utils too have deprecated the support with commit
> > > c788e48 ("ppc64_cpu: Remove smt_snooze_delay"). That was the only user
> > > of it.
> > > 
> > 
> > What would happen for users who may have a power-utils which is older and
> > doesn't have the said commit but want to try a newer kernel(with your
> > changes)
> > 
> > 
> 
> 
> Yes, looking at diff c788e48, older versions of powerpc-utils would print an
> error when trying to retrieve smt_snooze_delay.
> 
> -       if (!sysattr_is_readable("smt_snooze_delay")) {
> -               perror("Cannot retrieve smt snooze delay");
> -               return -2;
> -       }
> 
> 
> However, the failure is non-fatal in set_smt_state().
> The code sets update_ssd = 0 and continues with the SMT operation.
> 
> -       rc = get_smt_snooze_delay(&ssd, &inconsistent);
> -       if (rc)
> -               update_ssd = 0;
> -
>         for (i = 0; i < threads_in_system; i += threads_per_cpu) {
>                 /* Online means any thread on this core running, so check all
>                  * threads in the core, not just the first. */
> @@ -343,9 +316,6 @@ static int set_smt_state(int smt_state)
>                 }
>         }
> -       if (update_ssd)
> -               set_smt_snooze_delay(ssd);
> 
> 
> So while older versions may print a warning, their SMT operations should continue to work.
> 
> The snooze delay itself has had no effect since 2014,
> and powerpc-utils removed support for it in 2020.
> 
> So, given how long it has been, I guess we are good for removal. No?

Yes,  This I think is a valid stance, given that its going to print a
warning but not going to hurt its behaviour

Reviewed-by: Srikar Dronamraju <srikar@linux.ibm.com>

-- 
Thanks and Regards
Srikar Dronamraju

