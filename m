Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22BB1606A338
	for <linuxppc-dev@archiver.kernel.org>; Wed, 23 Dec 2026 04:16:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=A6s9Y+78
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jvJZm0q8Tz2yDm;
	Wed, 23 Dec 2026 15:16:00 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797999360;
	cv=none; b=a4RPIIOzQoL0+jhGvgJtwt68KyUWjyFvynEvdhf3IZVJxfKDspHs9p569JuR5H2US4QHGKfyci3ikeZtIP4kF0tnsEmDuTnNA+0X/lurwXfSgQitiEvcDHAVX3ZxHWUEEvnaY8w8EYgJYZXzgNmNyyfd8Q1I6KvGbBEy7ekLrE03Or23Hp8bLJYCtJxBe8LoETnDAhILQglAOt/NBiaEjCcQEncfh2tre9Y2dXer/HNPX4oiXCNEenQ66R37+zysNyPd3bwJXz5RWLnvbFiapIEarat85VWIhduiOY3wLtmzqJlyEDvkQJbwKvKXYWOsp2BrpzaB3fCEXW0tmnHJUg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797999360; c=relaxed/relaxed;
	bh=qFtIahHrMYVpJtMo6yNbPZDHZcjzbmZYk98QoPpyOj4=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=cMenDj8L3iX+BH8o1td3PvMz6coHvnMEbphm/93+D1cpGvSsEMhMZGMxUvthDgL6rzplB8uYxMQ4UBEl+gyrlMX2u/IuyooRNOEW3DjEgQZGN9/VMSn5ViIvkNmwId/vubwXXqfmO+60QiNJodm3dWn5hH8O97IB/bON5YDZxo6ihuVekW/qmJTkPC3fWxC1rh2lnzz2XzFj6VWbE9jSseEOihVe5txr7Y7WiabucHZw7sqSGjBWpGO46iIqVSYM8oDtMnTMX14m7pQgS5SsV96nunZwS+emIEo71fzugCkiCD/XywOeP28yE97QHKdImWu7PXuzIvZtQqiMta3z7Q==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=A6s9Y+78; dkim-atps=neutral; spf=pass (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=srikar@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=A6s9Y+78;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=srikar@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jvJZl2Z1Tz2yDD
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 23 Dec 2026 15:15:58 +1100 (AEDT)
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN41tYw1116114;
	Wed, 23 Dec 2026 04:15:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:reply-to:subject:to; s=pp1; bh=qFtIahHrMYVpJtMo6yNbP
	ZDHZcjzbmZYk98QoPpyOj4=; b=A6s9Y+78RbIQrourRqWtUXeqKXnfc1H9AwlNN
	T4z4vNjs8ueHT+tIDlyN3s6+hnG5Zl2MPw6ooQI5lQml+q3tW0ECGOlS3PWD9KYY
	zhryWE1/vPnFxFIYphAfvbhh2edNdhGuA3oOtAnUdQnI+iisSEi0Yeky1k0LKz9u
	SUzjDRvExfUAMvct91w7+dPD52UPTV5BYSNFH1MADENKdxhc9F4VDyUMVEhTx5GZ
	QoRiYGOVqVwFW02+xITrQCadE2kqZh2woDh1QuUckjZ8umcwO+6NkKroZeWW5yUJ
	vp8ntW25Gu8G4l5SZO3RJRGGwPp/zplQHwtQ3p/p3GT0D9DMA==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jp2sfwrcj-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 23 Dec 2026 04:15:49 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN44DMV1745195;
	Wed, 23 Dec 2026 04:15:48 GMT
Received: from smtprelay04.wdc07v.mail.ibm.com ([172.16.1.71])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jqw5g1qjm-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 23 Dec 2026 04:15:48 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com [10.241.53.100])
	by smtprelay04.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BN4FkX355050512
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 23 Dec 2026 04:15:46 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 4D4D158061;
	Wed, 23 Dec 2026 04:15:46 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 56A3958057;
	Wed, 23 Dec 2026 04:15:43 +0000 (GMT)
Received: from linux.ibm.com (unknown [9.126.150.29])
	by smtpav01.dal12v.mail.ibm.com (Postfix) with SMTP;
	Wed, 23 Dec 2026 04:15:43 +0000 (GMT)
Date: Wed, 23 Dec 2026 09:45:42 +0530
From: Srikar Dronamraju <srikar@linux.ibm.com>
To: Shrikanth Hegde <sshegde@linux.ibm.com>
Cc: maddy@linux.ibm.com, linuxppc-dev@lists.ozlabs.org,
        christophe.leroy@csgroup.eu, linux-kernel@vger.kernel.org,
        ritesh.list@gmail.com, npiggin@gmail.com, mpe@ellerman.id.au
Subject: Re: [PATCH 03/11] powerpc/setup: Remove stale
 ppc_do_canonicalize_irqs
Message-ID: <aytK7tyzYcude9wa@linux.ibm.com>
Reply-To: Srikar Dronamraju <srikar@linux.ibm.com>
References: <20261222133726.206675-1-sshegde@linux.ibm.com>
 <20261222133726.206675-4-sshegde@linux.ibm.com>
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
In-Reply-To: <20261222133726.206675-4-sshegde@linux.ibm.com>
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-ORIG-GUID: f_dM4tNID_f5MhaIP0i15qP3TF87S_TY
X-Proofpoint-GUID: z7ZKxofK0-qDL9DwgDj-izWPHDf5n7sC
X-Authority-Analysis: v=2.4 cv=frBJ914f c=1 sm=1 tr=0 ts=6b2b4af5 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=8nJEP1OIZ-IA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=V8glGbnc2Ofi9Qvn3v5h:22 a=VnNF1IyMAAAA:8
 a=m0HENwXS7-39Y_4frr8A:9 a=wPNLvfGTeEIA:10 a=zZCYzV9kfG8A:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAxMyBTYWx0ZWRfX9fHEh5EdOfj8
 a9Zq626QhCKkaNR7iCMi0kC2ButR9UP2Bybs07EfkDIy6apJmSdTCvfbUUFaCPSN9bHXvO76PrD
 0z7Wlx23oRb69AXq7+lkqEUjXo2MvGU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAxMyBTYWx0ZWRfXySe8m1B98bLV
 p1DAnQw/f/cEdP/Uf6hnFLk/ycEv1oKvx+pK1QYXHBIpIV++JyQJw1v8qFr8Dfy1LoHDYID+bxZ
 KbhHp7TLy1gQbO88s4N6doiBNq/r/R0eF6Ukp4p+aPsB6XVWYzMu9OwoSCcOlrawcMupmHX7uLg
 MF5DYnEvQc8Y/Od+FCxJTm+LsEeMfe/JpviI8Uyq2prTfRyLHOm91/xDQBYqI22e9X237y3Muaz
 2l9m0IeGm4FJwTNzJ5l9Vb9MhWljx4u7WT7XkuPsNKQ+XcYDBI8BfDn9P6tiPEceghK9m9YNnxd
 FaqFttiHToQNl5jCPstLeoe0SQ0auteEKxfShB+Drj6YftdYiDB3fLAZR0+Mob8Nsxjeht/wrpC
 GmXDoMDXYv4BGgHrW+WAgkytW3v+qhCIMUveUkAROAhTVyNSjWLCnYeNn1zdJic8DJjskwO/XDg
 XqG1KammohY5GjTcSnA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_02,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 adultscore=0 malwarescore=0 bulkscore=0
 impostorscore=0 lowpriorityscore=0 phishscore=0 clxscore=1015
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612230013
X-Spam-Status: No, score=-4.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

* Shrikanth Hegde <sshegde@linux.ibm.com> [2026-12-22 19:07:18]:

>  
> -#ifdef __DO_IRQ_CANON
> -/* XXX should go elsewhere eventually */
> -int ppc_do_canonicalize_irqs;
> -EXPORT_SYMBOL(ppc_do_canonicalize_irqs);
> -#endif
> -

If exported, they can be used by modules outside the kernel tree.
Now those start failing. Should we deprecate first and remove?

I am not sure if anyone is using but need verification on whats the removal
process for exported symbols.

-- 
Thanks and Regards
Srikar Dronamraju

