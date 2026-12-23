Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A147A606A31A
	for <linuxppc-dev@archiver.kernel.org>; Wed, 23 Dec 2026 04:48:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=UOLzMzq0
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jvKHl2X4Cz2yl0;
	Wed, 23 Dec 2026 15:48:03 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798001283;
	cv=none; b=ipTz6m0+LTzEnYTgqRyJLgmXDEwW+f2RmPr/jfNnsM3+39/eAIY+Ckq1XtZEyG6Ko4YM6Pur7flH0MmaUp882VlWUdl7YY385LMklSFUT/3ws4Ba/m2iji6CQVoJkckJMNI33dg2TLYZCIC1ebPMadhwF5AyUc92ZnbX3yHaH9BZpxC+NwkzU+WUXqXQqvRk7MzCJseVztSKmMcf5byoVOE3qYbnU/tkhVox1Vc0ajAX1wg+bkBSwDCHg/YO4aLPMswrp8bnlKAVcuLM7BB7sB4n7oMgfsJ1Rxzl6Jt0OaQ9oWba5mkx9HkWqt1cSx+vtke0gaxDlcO4pGwchwUjYA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798001283; c=relaxed/relaxed;
	bh=oSqYG+ZnQ+plVED8cgyW3lhZs404CebZyj0vJPVfA/U=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=WQEfhakulEQHg9TTiAKBPq57eoKov6fhwq3Yr0AHg+szzondhHYpbpdtTGUsQxNwEBd1i3O/34ehQctKC4PnsOKz5FvXdYuX39vXbzdhTAHt7WhTKJNM43xq/R2PMNYZw/ekfy+nsTB0p4QFbWbMV1Tcd3AqUm93dT8JQzVXIC/AmbqTRFg44CnzSEMYXjLyONUvrJURl79OkyhsYWohyavKj3GxBry+dUV9dJMK/K1ujGa6ArcG++/2xZDJMc944et9CJBZJgVOXHBEtKZymbEe0qRHDUTzeemVhaxtznyGffjYWMJcaenDYG0kY4KN7DP2CL8sUpkb797uByKKcA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=UOLzMzq0; dkim-atps=neutral; spf=pass (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=srikar@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=UOLzMzq0;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=srikar@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jvKHk4GF4z2ykn
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 23 Dec 2026 15:48:02 +1100 (AEDT)
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN41HLo1113634;
	Wed, 23 Dec 2026 04:12:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:reply-to:subject:to; s=pp1; bh=oSqYG+ZnQ+plVED8cgyW3
	lhZs404CebZyj0vJPVfA/U=; b=UOLzMzq0zekhns6ddPBTMHO6C4vQRCBflogo5
	SkaYz27FSC3sgu+pD7OAMqwltisvKyQDPXQCkdcYU/DPt7dFuydhK0WhefOWAsV7
	HVb9MgKqylHQ/kcfIcuvLiW92Q/IFYbKxfmj0N/M+KGyCk3m3+y23yICQ1VPyDmk
	oMk+grxtZyefI8anR86bDo8d0Qi26hsp9IvDFZns6AVcScUCISZRrlR38XBz2Sbi
	CXUK0DWjL7cqXPXi6hf2BilBuOH7/vDRIMqD92A9HDBA3uJloDk/p+jNYlNG/QmN
	ex9dDdEkFLCCYTsRuzXuKZSt+KORVdANkcJUI3Wrh4f1E/1iw==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jp2sfwr3e-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 23 Dec 2026 04:12:30 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN44LKd639824;
	Wed, 23 Dec 2026 04:12:29 GMT
Received: from smtprelay05.wdc07v.mail.ibm.com ([172.16.1.72])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jr40vggbt-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 23 Dec 2026 04:12:29 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com [10.39.53.230])
	by smtprelay05.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BN4CSfD14090996
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 23 Dec 2026 04:12:28 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 16AB958064;
	Wed, 23 Dec 2026 04:12:28 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id C0C3B5805C;
	Wed, 23 Dec 2026 04:12:24 +0000 (GMT)
Received: from linux.ibm.com (unknown [9.126.150.29])
	by smtpav03.wdc07v.mail.ibm.com (Postfix) with SMTP;
	Wed, 23 Dec 2026 04:12:24 +0000 (GMT)
Date: Wed, 23 Dec 2026 09:42:22 +0530
From: Srikar Dronamraju <srikar@linux.ibm.com>
To: Shrikanth Hegde <sshegde@linux.ibm.com>
Cc: maddy@linux.ibm.com, linuxppc-dev@lists.ozlabs.org,
        christophe.leroy@csgroup.eu, linux-kernel@vger.kernel.org,
        ritesh.list@gmail.com, npiggin@gmail.com, mpe@ellerman.id.au
Subject: Re: [PATCH 02/11] powerpc/sysfs: Remove stale smt-snooze-delay=
Message-ID: <aytKJgV7NOx1e-_9@linux.ibm.com>
Reply-To: Srikar Dronamraju <srikar@linux.ibm.com>
References: <20261222133726.206675-1-sshegde@linux.ibm.com>
 <20261222133726.206675-3-sshegde@linux.ibm.com>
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
In-Reply-To: <20261222133726.206675-3-sshegde@linux.ibm.com>
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-ORIG-GUID: u_3qa5c2Lq8ibZlLFcXviiiBgs5hH6hc
X-Proofpoint-GUID: UdgZnwOEEomlUNcu9sBj4vrgYnLrlfXM
X-Authority-Analysis: v=2.4 cv=frBJ914f c=1 sm=1 tr=0 ts=6b2b4a2e cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=8nJEP1OIZ-IA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=V8glGbnc2Ofi9Qvn3v5h:22 a=VnNF1IyMAAAA:8
 a=ivOrgI8PELmIJumd_XQA:9 a=wPNLvfGTeEIA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAxMyBTYWx0ZWRfX8C18h5Jdfh0O
 MFVeHS8ND7zRgtwHhE6/1rpiwdhVQeEA6mVAorYy7O/DcxyvtF+nQLrEswQxhxDFkQ3eNoUO0oh
 kpMWLLyC8CcR4WIdZ2GOyoXYjU64Iug=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAxMyBTYWx0ZWRfX2ievg90OFaIV
 PaEgNMeF31iB333LAJBXdnR/jTcpgt+8IzCx+7Undobfv5QoSOMO9athVnYVXt/Q+Q+vy3LburF
 fcY8rs8f9gROdDyJnEueiIcf63gKaxCcxRKBUtsKqkD/G1pqt8rZ0aPXiLeP/Ie8qPDC4t/h061
 mg91gtVvPeAGchEKBil41wYGdZwvUnszmqDpErWu7hheeKJq2Sba0lHg4szQTFkdzx0p+IfUG2+
 BM0KDebuQWKtxyW97MryRWuDVVeto/p39/2QdmNfEJ05E16/3cUbUqFnjYPBW6h3fp2dXM/5mkZ
 rWXkz6TvbLm7g9qpuX9W41YaytcBpAghTwMyZT4zfrNJYKn+sSia+2y5ydAbmUkqpCNvA9fTOo4
 BddROFTDGFfCRYDZM6dvWS2pAnZeDCsg3TAvazLh2mzGci/Y2d/fV3+DejekF4oaBqYhYgRMLhG
 tz1NNGUJh1ZVlqketSQ==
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

* Shrikanth Hegde <sshegde@linux.ibm.com> [2026-12-22 19:07:17]:

> The SMT snooze delay has not been functional since commit
> 3fa8cad82b94 ("powerpc/pseries/cpuidle: smt-snooze-delay cleanup").
> 
> The sysfs attribute currently returns a fixed value of 100 on reads
> and ignores writes, while the kernel command-line parameter has no
> effect.
> 
> power-utils too have deprecated the support with commit
> c788e48 ("ppc64_cpu: Remove smt_snooze_delay"). That was the only user
> of it.
> 

What would happen for users who may have a power-utils which is older and
doesn't have the said commit but want to try a newer kernel(with your
changes)


-- 
Thanks and Regards
Srikar Dronamraju

