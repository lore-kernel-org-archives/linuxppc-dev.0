Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3312D606A688
	for <linuxppc-dev@archiver.kernel.org>; Fri,  1 Jan 2027 14:16:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=BYr6lk7z
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4k15Tz4PcHz2yl0;
	Sat, 02 Jan 2027 01:16:55 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798813015;
	cv=none; b=YhaOGW/ZNEZvQYC6ZROF7uWebKO4TksStscq8HHmHcWUH0FTgdeOGlSyNZ5GsAS8UHvse38NyjKxL/yuFS5kyRoKWILx/uhwE7Cg6anEHmgeLp5E0b6ZfoHif3gN8KLNjuSPaQZhra2RGqX4Dex0jFLZ6c0KbzApK0Ei8ykdOO5eV0WATz6/Bk04uemugx5mTSkX7+XpBmrISaL5OZ3jL08pvY7NPJ1Fvf1wkn6PYQ47xs8WB5LjlHfFXBJkeajREPIOey89Wy5T98Y6W7M7esdbWJsotjsGYAlC8OnLK1qjDhXD+bfpoWcD+IFNiqzBIBUPwDQNRDwnv+QLzpK3iA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798813015; c=relaxed/relaxed;
	bh=Oh7vgpRzauopVN8xrNxEnRW+YU3aw84Z5XszgAkB3rA=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=Mxsn14Rj1gaqYF8o8U45buIHvHtrYlgOsxmAgvHvZ6EFZHKYq/ADGtMozS/bMyiukDMFINGRz9j7zttkZdNc22j9wMr77H3LFp6GRr8/TPpEUndKL8OQCqrrspzuzwxJtIh6fuAKDoecLGMvvkpJgGgPppcWBK5fXdkSM3hOfbR5AMfvXtX7AINknZMA3z36uN5i4NKWQX9As3gicACP9LImDUxGJyXVq5EW7eHZqEcazfMqsUDJ8xi67T8F0yuXB7FoSTj9soLFzjN530r5ZmR3DofkHFzPqmhY6kaYFi7X3FV4xRQt+k2En4mW5URv6Gqer+CAFBju6MKtgVsBKg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=BYr6lk7z; dkim-atps=neutral; spf=pass (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=gautam@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=BYr6lk7z;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=gautam@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4k15Ty2pDkz2yCQ
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 02 Jan 2027 01:16:53 +1100 (AEDT)
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 701B0EOa2080066;
	Fri, 1 Jan 2027 14:16:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pp1; bh=Oh7vgpRzauopVN8xrNxEnRW+YU3aw8
	4Z5XszgAkB3rA=; b=BYr6lk7zPb/fo2rkBql3uoL0/Ad86E7anu6y/vt6zwousE
	OVXhyqdFxBimvs62B0/TPjvYkUiDXTpHFTRkLnc66br5q62vqEF8PmTvLE1i2dco
	qhhbecPsmI3YDVy85VrDx5F0SLH61GytX0EBVaWKYsNRr4Tlh91A07pep8LlC5sp
	XZp93gpJUYPX2iC/OtheVm8C1smRh9rhkO5Fi2xQEhwy6VLpIX8wXUfbm0oTOyV6
	s9cnp6b/ygSo+g2UD0mSnwb+L+3/FDB5fYW/lEA0BXI5/m+EYPtHG1KW56RrsyxB
	uVCVocrzxzms8d6LEi4Jp/v9McYz/h4eA23kU8kg==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jt58rdahf-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 01 Jan 2027 14:16:43 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 701AnIYj3175648;
	Fri, 1 Jan 2027 14:16:43 GMT
Received: from smtprelay06.wdc07v.mail.ibm.com ([172.16.1.73])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jx7g9s0yt-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 01 Jan 2027 14:16:43 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (smtpav02.wdc07v.mail.ibm.com [10.39.53.229])
	by smtprelay06.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 701EGfag38076864
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 1 Jan 2027 14:16:41 GMT
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 5F1645805B;
	Fri,  1 Jan 2027 14:16:41 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id ED83958059;
	Fri,  1 Jan 2027 14:16:36 +0000 (GMT)
Received: from li-fbf77acc-29ba-11b2-a85c-e8e934f50a46.ibm.com (unknown [9.39.27.61])
	by smtpav02.wdc07v.mail.ibm.com (Postfix) with ESMTPS;
	Fri,  1 Jan 2027 14:16:36 +0000 (GMT)
Date: Fri, 1 Jan 2027 19:46:32 +0530
From: Gautam Menghani <gautam@linux.ibm.com>
To: maddy@linux.ibm.com, mpe@ellerman.id.au, npiggin@gmail.com,
        chleroy@kernel.org, ritesh.list@gmail.com, atrajeev@linux.ibm.com,
        amachhiw@linux.ibm.com, sshegde@linux.ibm.com
Cc: linuxppc-dev@lists.ozlabs.org, kvm@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 2/4] Revert "powerpc/kvm: Add vpa latency counters to
 kvm_vcpu_arch"
Message-ID: <aze0yeLY-PEfpOzp@li-fbf77acc-29ba-11b2-a85c-e8e934f50a46.ibm.com>
References: <20270101131508.215467-1-gautam@linux.ibm.com>
 <20270101131508.215467-3-gautam@linux.ibm.com>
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
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20270101131508.215467-3-gautam@linux.ibm.com>
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjcwMTAxMDA1NSBTYWx0ZWRfX7jDWP2GF6J6Q
 h8yG3O+ZJ+muGDGEwQeSkPNFxwYqfbOny0qAp3e0dYJZ8V3okBisKVRuUhz4Y0lW8ELELkqUA7C
 EWmlzop/79c7TE2CsRRfe2fLD/YWxrBKUiLbzgJKCNCnGoqgJS03vKaYP1EwQdaFbqGxtGvRxM3
 hr8fj0eIfZ09hAskd7nh8/0BykYyDP7td9lvTyBx34irKShwpP0d4GsKDqlbEm4aCOCQCKSauCW
 7crBxKQN6AtBrHxYN0DHAJOgLoP1Xe9aivkK6YN/BYZdLRXblHlDh8QKBrhQApc5izhuCR5DM1B
 oqLtAJosf11oSDVCYbhzJjMvVjZ7fwL8TVa9PSQN0VPkb7DHjDOC42sbvlvcY2sW8/Pas6oeYHZ
 Siyu6pFFaMG459OOjapwJy2AJ3SKutX4LteOev2J5oO5tiwJBqKg32KZcCJv9OZvVh+vVF/w1JV
 yCC7CFnTSjMOFQFcRNw==
X-Authority-Analysis: v=2.4 cv=IuSL47/g c=1 sm=1 tr=0 ts=6b37b54c cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=kj9zAlcOel0A:10 a=YY_-XKmoFe4A:10 a=6gVrcd9FczAA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22 a=uAbxVGIbfxUO_5tXvNgY:22
 a=VnNF1IyMAAAA:8 a=JQ4jFZ65FENJkhqXtSUA:9 a=CjuIK1q_8ugA:10
 a=NWVoK91CQySWRX1oVYDe:22
X-Proofpoint-GUID: yvMrzpQ7bo-6E996vsBmhLrkxoA_1eCI
X-Proofpoint-Spam-Info: AW1haW4tMjcwMTAxMDA1NSBTYWx0ZWRfXzSi3j3LSiLqH
 EqcdYePO3o9l4nuh0VsPktYqNXWfpRIqhcZWGGOVTLF9b7S2sTAn4Jakv5rY+jNmv0veZVliAOd
 GiFFAQaydSZyMDxzU/qbZigrK7qtmIY=
X-Proofpoint-ORIG-GUID: bNUmfYG0vSPrveMuOkkmlWEPKUvvoOqz
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2027-01-01_03,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 lowpriorityscore=0 suspectscore=0 phishscore=0
 spamscore=0 impostorscore=0 bulkscore=0 malwarescore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2701010055
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Jan 01, 2027 at 06:45:00PM +0530, Gautam Menghani wrote:
> This reverts commit 5f0b48c6a168994cc09d02888c2d939eba2af193.
> 
> The counters introduced for storing latency values in struct
> kvm_vcpu_arch are no longer needed since the code using them has been
> removed.
> 
> Signed-off-by: Gautam Menghani <gautam@linux.ibm.com>
> ---

I missed adding the Fixes and Cc: stable tags, will wait for review
comments before sending a new version.

