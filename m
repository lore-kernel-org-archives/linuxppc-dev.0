Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EE16606A329
	for <linuxppc-dev@archiver.kernel.org>; Wed, 16 Dec 2026 03:18:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=UO0cxUTa
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jpzd45fdQz3cHx;
	Wed, 16 Dec 2026 14:18:00 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797391080;
	cv=none; b=L+ZIB9uZvbDpiDJ9TLHBc7HK5ART+mqjW2IFLpu3C8Y9gLhS1JmFBvdmrK2carI8xRGxHCU0vFMB/Ts5HABnf2JcjiVBZo1YjW4dANNc8ximF2lNtBU43SBCZ24ZBGI3S8A8CpU5GBvULhl1yOfkpkFY+u2uNatUk8++nhAqt/urZRoQfzN3CPM3GZ8CeoTPB0YNZhth73p/GrlzkfSyctdzn3Xv+ttCd3fu1cO4l3bGBf9Wi9yQrtRgXydh6Y7CcarKrx1+O5B+Q7iEzWnrp13V+nr3r36reY2UMtCFtxcljeBAly5qPy75qtmD2/ncimOWG4D1w5GCVK4kTGIIGA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797391080; c=relaxed/relaxed;
	bh=6Dt+jegM69jRGathfPEAWQVSGedkq9fUuGuOjUBrJpU=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=RDSFmzbfq/nBXHX01hRFf3gQolwJUjC0YXYHGSVc+YGDTpOdTR1HZDHdD2XpTnDQCQao8xWzDq7PGw1X70tpUcd68tp4nda5qt+O8pYBP9gLGQUEeKmcf6WgXOPlzN8aLljxFER1EI98HyBLOzlHTkR7lE7N56ZLBYPZrSK4Qcw7XGFP36tOtluIesmBkiyoMqxLtgDxusa2143nDvznznleAhq17UN2c1c8ka/ErS39mRz/8mvPxOlkB6kcdjO3LiTs482WUNFlOBkHh3JaRKySZQOsO9YYquwBPA3MmH70OOhnGLsxMSKqEXcEjAkhqfHtF+Ec5mqDUni7YrRL2w==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=UO0cxUTa; dkim-atps=neutral; spf=pass (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=maddy@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=UO0cxUTa;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=maddy@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jpzd361D6z30TY
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 16 Dec 2026 14:17:59 +1100 (AEDT)
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG20HMs2476551;
	Wed, 16 Dec 2026 03:17:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=6Dt+je
	gM69jRGathfPEAWQVSGedkq9fUuGuOjUBrJpU=; b=UO0cxUTaxij+hBC8gqPvub
	QCoedDlw5Xa27VTcG1m7Ps9uWdlxv6leggizgG5QYhgc7iiSBSg6g6XVRVTKFlVu
	KT4l1NT2abTlKpxxQ+ET0i4c/Km3vayhUB7rI6YPM0Fz80ZeJ8wd135JqqvzRoSC
	cmQ3xKVfF0ndmO2kVoxAMDRD5QLgrTWtAyD85f9Tpunu5vIJgGIMXraRGoH7eV4e
	H6+Ch8bqvCuCtJhFse3o+jvPmfnkbyz9bUSeqILQyS03eAENBrdlmstljmb2Dsgm
	qwWlbp8HeADIYfOcW3QMKoH95EYbU/rVZuT4fyb2x75HHWbkRDSCTroEzgARxeUg
	==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jhhjprfb5-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 03:17:49 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG1nT6w3384242;
	Wed, 16 Dec 2026 03:17:49 GMT
Received: from smtprelay04.dal12v.mail.ibm.com ([172.16.1.6])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jk725tyft-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 03:17:49 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (smtpav01.wdc07v.mail.ibm.com [10.39.53.228])
	by smtprelay04.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BG3HmsL20513394
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 16 Dec 2026 03:17:48 GMT
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 3A31958055;
	Wed, 16 Dec 2026 03:17:48 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 50E1058066;
	Wed, 16 Dec 2026 03:17:44 +0000 (GMT)
Received: from Linuxdev.damusercontent.com (unknown [9.43.48.174])
	by smtpav01.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Wed, 16 Dec 2026 03:17:43 +0000 (GMT)
From: Madhavan Srinivasan <maddy@linux.ibm.com>
To: gbatra@linux.ibm.com, mpe@ellerman.id.au, npiggin@gmail.com,
        chleroy@kernel.org, kees@kernel.org,
        Haoxiang Li <haoxiang_li2024@163.com>
Cc: linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] powerpc/pseries/iommu: Add check for iommu_pseries_alloc_group()
Date: Wed, 16 Dec 2026 08:47:42 +0530
Message-ID: <179739038676.235156.2220653626058438847.b4-ty@linux.ibm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20260623142918.2287696-1-haoxiang_li2024@163.com>
References: <20260623142918.2287696-1-haoxiang_li2024@163.com>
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-GUID: prTbfpB5fOec23Q9Kdu2FC8c-LY2AZrH
X-Authority-Analysis: v=2.4 cv=cZZHPXDM c=1 sm=1 tr=0 ts=6b2202de cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VwQbUJbxAAAA:8
 a=1yXmEDdQBWuWtFcsh1UA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAxMSBTYWx0ZWRfXyArvDbEQa3di
 YKCq4F4BizI2xu7Q1FqDe3VhAEQLIfDhQcBeYyP8gXSdS2fbfqUPPbAl7GkpISUp+E0rUmZ00YM
 GT59PnkJCRB0TJkm/okdvVEeTJy326Q=
X-Proofpoint-ORIG-GUID: fbPQlBzJot8ty9d8wiDtxI9AmjJ1ar5M
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAxMSBTYWx0ZWRfX2sC80R43ocdk
 1DToCQw6WACcBeobQGODlxB80QbumfCzg/0cHz2m/ggYiTshWkM5O0JDPY2lICTi50GGFuJtqO9
 i9dFPCpQgdem85LNP6AagBN/0KCYHEQASuJFmCANghw1lBcAMUgD2LZHyLvYVA73/PhpSKZjYr3
 vAli8HLBdLP2QyMhO9JSQLkwd7OXVMSkkaQ7v7q5rxoct8yaAwXfVueAYWy56oVHsVu8u/4rZRa
 0fcWKAvucU8Q+VF7g6503y90bsGJfsdKwjZovx49oHQQWO2NwGPOIPz0MGODV4fafe0X4bqSfr9
 hL6K/IZau600fbZraRYtVsa6S9N1S4YoyQp8sxnHLl2NYOfhpMvPAKtjp/vgIpN1N42dw9eqrcb
 7zwdXbOkiR/VZJ7WA0pJNumUNSFYfR3/5/XBW83gW0Wg+Oxsvtzv6NvbT59UotKM5i+Ffo7NiuV
 /bSFJbajf7nSe5trQKQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 phishscore=0 priorityscore=1501 adultscore=0
 spamscore=0 impostorscore=0 bulkscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160011
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 23 Jun 2026 22:29:18 +0800, Haoxiang Li wrote:
> Add check for the return value of iommu_pseries_alloc_group()
> to prevent potential null pointer dereferences.
> 
> 

Applied to powerpc/next.

[1/1] powerpc/pseries/iommu: Add check for iommu_pseries_alloc_group()
      https://git.kernel.org/powerpc/c/4aafa512fabaa72fcdd4ad30a3b301778ace1591

cheers

