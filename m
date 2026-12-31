Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFD0F606A685
	for <linuxppc-dev@archiver.kernel.org>; Thu, 31 Dec 2026 14:43:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=ftWmYGzD
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4k0V7C0KXFz2ySH;
	Fri, 01 Jan 2027 01:43:35 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798728214;
	cv=none; b=PyTABIi/4VVSu+GrLAcLwk1TSXbyffr+45SV8xD4wbHocbyHy4uDQsGnmEfKaNBt3JT2INiEV+RVG8909frrMLeFbSL/mt6O9cl1JBtVIkUKUHC7u3YAx/T9wGSnrcyhSGNfMphblcnmi15cuHpqBrcvFdeIS4OwAKi8fUa6fTgDige7vl5xr0vUH26b38OnLVNh/hmG8IJaiDXTqf+iT/RQO87nT0JevbTy/uJl33zkwGZqsSzb+NVHfC+cRSIkfDn5+eYOHKhtK/UWXi0iecWEYMFZUJvXZY3UTsxscVwMuKduk7J49gydn4n7Sx6EZIaUMurIUlkDlh+AB6EO9g==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798728214; c=relaxed/relaxed;
	bh=DjqGKSXeFkBO/nsksoE7djR4ZtF4oZvyUieRkZolj9k=;
	h=Message-ID:Date:MIME-Version:From:Subject:To:Cc:References:
	 In-Reply-To:Content-Type; b=mVApG02L6cxHilVVVk3OtH+S9AQhbbOpnE6dVrRL1XqrtXniPHtZQHxQtiGRkpnbJLqM1X87S/ogDX5Sv/8W7repokGEnMMz1bw59NPF2wyZXz8wSrBvEg14YWRLrCFjyvx51001BQhUHx1Y5w27+xVXdfROyrK2T/GaC8JkTQXDOsP8IY7n2R1kpDBc1yArGDNss5wWhffTx1ZxcnSNUE2c0U3F+39lL6p5cn46kFNx3VHTzT5D2LbbZq1NOZ7IVWjoqEXRNDOd7uZ57joqBZL4yxtkTX90aQdSOXqQDg3wqQxNJx3zFN8PwBaTXxPSlGBcMIKqGXtz16s4TDYH9A==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=ftWmYGzD; dkim-atps=neutral; spf=pass (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=tasmiya@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=ftWmYGzD;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=tasmiya@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4k0V795m8Jz2ySD
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 01 Jan 2027 01:43:32 +1100 (AEDT)
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BVD0Yh04015515;
	Thu, 31 Dec 2026 14:43:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=DjqGKS
	XeFkBO/nsksoE7djR4ZtF4oZvyUieRkZolj9k=; b=ftWmYGzDKN9SkEGy3JE2N/
	/Bki6vpCbG7WngTwgsNBztLe0WjqSNqSxwZ8AnkY6cmCPu5lZIjW+4ayEcunFmYM
	b0rzCuaLQC/hI0Xs+gyd071qLk2/QbDG5caCqtX2Cnzv4Zt1g7/xT6IbF7UfyNZ6
	rla3XIQtQEFZep8j9IVDk5D+jtDNLQ5w2UqKLoGTc0UkgplaKJE+Q3JFpDKRvK3C
	TQVdlMkzvd9cJdDi9bRNqn6pPpHZjQQLNdxR+9yLQ8Bp/GGpSxZU1NSYeHrSY9L4
	i3xjup3W8Dp4gRSIzrEFHoy7QAe5YxDoNrcSQkrqT+E0G3UUKNq/eAc7duIVaJ5Q
	==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jt40ea094-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 31 Dec 2026 14:43:11 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BVCnIWv2946882;
	Thu, 31 Dec 2026 14:43:11 GMT
Received: from smtprelay03.wdc07v.mail.ibm.com ([172.16.1.70])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jwqabg9j3-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 31 Dec 2026 14:43:11 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (smtpav02.dal12v.mail.ibm.com [10.241.53.101])
	by smtprelay03.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BVEgEhs30540450
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 31 Dec 2026 14:42:14 GMT
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id B52E05805C;
	Thu, 31 Dec 2026 14:43:09 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 69D7358051;
	Thu, 31 Dec 2026 14:43:05 +0000 (GMT)
Received: from [9.61.250.1] (unknown [9.61.250.1])
	by smtpav02.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Thu, 31 Dec 2026 14:43:05 +0000 (GMT)
Message-ID: <29400362-cbf3-4337-babc-61f4bec7375b@linux.ibm.com>
Date: Thu, 31 Dec 2026 20:13:03 +0530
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
From: tasmiya <tasmiya@linux.ibm.com>
Subject: Re: [PATCH 0/1] powerpc: Fix usable-memory parsing for skipped LMBs
To: Sourabh Jain <sourabhjain@linux.ibm.com>, linuxppc-dev@lists.ozlabs.org,
        maddy@linux.ibm.com, mpe@ellerman.id.au, ritesh.list@gmail.com,
        sshegde@linux.ibm.com
Cc: npiggin@gmail.com, chleroy@kernel.org, shivangu@linux.ibm.com,
        hbathini@linux.ibm.com, adityag@linux.ibm.com, venkat88@linux.ibm.com,
        stable@vger.kernel.org, kexec@lists.infradead.org
References: <20261230104923.929019-1-sourabhjain@linux.ibm.com>
Content-Language: en-US
In-Reply-To: <20261230104923.929019-1-sourabhjain@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDA1NyBTYWx0ZWRfX2MtfYnO5MtOj
 v6LSk2D1HTckIjhfu2S/SpmXRwCOpcKhLLEM/upbfNITDP6BSIi0txesAYQ+WUaVUbGYxSmMN0p
 oJbz6iceHW2y/7dZ01Jd4USjFWpNKlM=
X-Proofpoint-ORIG-GUID: KU5qF_DAfXfLP-qL_uX70nRizc_HzSTt
X-Proofpoint-GUID: 4OthaV_JqyZBms2jbMVseb2Qxi9ai7k-
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDA1NyBTYWx0ZWRfX0fj9t/oPrmn5
 uVE+Au+D4l3Zsqka0t+aINOuVVMQq9rBxgCYGA4D54S6Jhw7TWMv032f2h+Mm7X8xCeNagOC5uU
 UvFru+uE3fvXGoaokD4UR+PxhiFBf/iHnDHnZIaUyGIFJynDo6ruDT8kcNidiKauRRzjY1ZOaLa
 dBq2nf5O8RAts/NCEZcerONIwXMkSAQl6sP4Z1rQgrOgW9IkMX2SAUcbRo7lkCuRomIDBEH/Qax
 VlmwPhnvjtEj65ZZa42lnudspbkKKuIsNK+uVOSVRE5cOqkPGIB35vDkMIea/dJdu9lslmX70dh
 Tc4JaHSrhbzYD91RIvzzYZkNy4dIc7OpTyy8W9msc5esbYW6YSeZI3/5veAi+QWSIb7l0jYUDbe
 DcHD0wx9ahHfE4Lcjtl9vjyoxuYfV25+CTgmTSEFcwf6gq8tShaIyj962LhtgaYOLSVNVPzewzr
 fyXwVWuZVr82NGWwrcA==
X-Authority-Analysis: v=2.4 cv=bufZl0ai c=1 sm=1 tr=0 ts=6b366a00 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=V8glGbnc2Ofi9Qvn3v5h:22 a=VnNF1IyMAAAA:8
 a=N3Qt71MpFtiJLhKNUQEA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_04,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 clxscore=1011 suspectscore=0 lowpriorityscore=0 adultscore=0
 bulkscore=0 malwarescore=0 impostorscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612310057
X-Spam-Status: No, score=-10.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Greetings,

With the provided fix the issue is not reproducible.

I have tested the issue on my KVM guest with coldplug/Hotplug/Hot-unplug 
of different dimm sizes (512MB, 1GB and 2GB) and also with different 
crashkernel sizes (512M and 1024M), No issues found.


Tested-by: Tasmiya Nalatwad <tasmiya@linux.ibm.com>


Thank you,
Tasmiya

