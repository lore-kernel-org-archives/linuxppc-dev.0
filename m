Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DB70606A31A
	for <linuxppc-dev@archiver.kernel.org>; Thu, 10 Dec 2026 07:00:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=R57WDjKe
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jlNrR5QPJz2xqL;
	Thu, 10 Dec 2026 18:00:23 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796886023;
	cv=none; b=aJ6kAvQQX0EZXXC3cdRnZPsipzbIULwndOKfLcvTqS3Rkz9l6ty87fBTDohQL/EeSwlLcOPduxTofEEOCNe+OqRyHpsTQJDmMfTIL2kjuVNckxiF3E4/mJMmM90AsPzRO81qrtHDaMtZtDzwKW5OehTHHuhEK1O/xBRi+vPMejTNRKY4i6nn8vDp295LUJ4I4DBGJ5yWX4/hcSmPPEU8RVtYoXMNq2NKSw+Zg+DflIKfn/Lcn5FYPmhHRhqEX/qU2FqNCDrOy4XrPF6VkMIS1Ys9TeJYn6C0JYxay7mmt+bBdi0y2X5pweT2jCMyom1Tvev3UsCOoJ1af7AWVybp2A==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796886023; c=relaxed/relaxed;
	bh=jswWB4s+aApK2zrTCuPxWoAWDsGfbKbpxD0X4wz9Gdw=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=kfn8HVGqW8dbnkw3KwuFw4whSYVOEmNBbeVNZWdwfLaLj0AEaxHvMeznUg5gG5FgOR1niu72jbLEsYmSYVEqOkfZQWLj//J4Clu+GARh51iHc1cJh7W7LAHNAD9mrerbKqhzI9Y8NFewjQSiR1VBeX2a0czyyw/+uiAtmAlm7vrdso322LbqCU62p9agfhWFIFLiRwgkF/fZ/8vlKb7/y1RRnJlvaODAoLDKTW8I+lLRusUerztRpAV5D85Xdxhub5DM4RPlGFMkmvSAFYFKxt0NAse6dmmW6/8mcSitlU6V0p8n6TkBRg3py1JeMOuF1pvO0Gsa+yvpr4eaRgQG0g==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=R57WDjKe; dkim-atps=neutral; spf=pass (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=maddy@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=R57WDjKe;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=maddy@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jlNrQ6fWxz2xnh
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 10 Dec 2026 18:00:22 +1100 (AEDT)
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9MpO7J1844432;
	Thu, 10 Dec 2026 07:00:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=jswWB4
	s+aApK2zrTCuPxWoAWDsGfbKbpxD0X4wz9Gdw=; b=R57WDjKeliEvbwd/AdtssO
	ZTmFqlQpYBr8Hc4M0yd3EJ84vtSRFAZ5qC0xvoSgwezk/mjWz5vmZvUeegLbDdGf
	mr1zUb1vOH+bP0B98ukcPlCL68fYOVjkmFaKHt3lTWUCqLzbqnBxNYLihOsm1T9d
	mqbzuYYIf3sDBi2/AaA99jSxqYe76TxBTls9Kv2xjq5urOY71LUwvmGt1AN+RCT7
	jsnsfKZ98cSGQmBeSVxf6iGEheP6RpBV29FsiHCrXUcAKn1CPBOlmTWv0y5oSaG0
	0aQ3LDOPvrA4UmvxwfywbbdZndk0OEVMzDE0GKuTWcHdjJo5QXIBgrMnT+PIxNfg
	==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca9qyxh7-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 07:00:03 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA23lQg1052784;
	Thu, 10 Dec 2026 07:00:02 GMT
Received: from smtprelay06.wdc07v.mail.ibm.com ([172.16.1.73])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jf0j6cqtm-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 07:00:02 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (smtpav01.wdc07v.mail.ibm.com [10.39.53.228])
	by smtprelay06.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BA7021R14549744
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 10 Dec 2026 07:00:02 GMT
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 2058758067;
	Thu, 10 Dec 2026 07:00:02 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 012C45806F;
	Thu, 10 Dec 2026 06:59:57 +0000 (GMT)
Received: from Linuxdev.damusercontent.com (unknown [9.43.115.185])
	by smtpav01.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Thu, 10 Dec 2026 06:59:56 +0000 (GMT)
From: Madhavan Srinivasan <maddy@linux.ibm.com>
To: Pengpeng Hou <hppiscas@163.com>
Cc: Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>,
        "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
        "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
        Shrikanth Hegde <sshegde@linux.ibm.com>, linuxppc-dev@lists.ozlabs.org,
        Jochen Friedrich <jochen@scram.de>, Andi Shyti <andi.shyti@kernel.org>,
        linux-i2c@vger.kernel.org
Subject: Re: [PATCH] powerpc/82xx: km82xx: use IS_ENABLED(CONFIG_I2C_CPM)
Date: Thu, 10 Dec 2026 12:29:55 +0530
Message-ID: <179688591767.472712.18419937029655282774.b4-ty@linux.ibm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <179635151046.74470.3710088250720310471@163.com>
References: <179635151046.74470.3710088250720310471@163.com>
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
X-Proofpoint-GUID: cZpk6R59Yt2Ef1WpwEf7E1iF-g1ywtVt
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAyNyBTYWx0ZWRfX7HGyu4BxarK8
 Gizh8avxcBv747OfVH7un0kWISshoo2z/uEPZzIAQpv9lHXWoKraeu+qxcccIalp6rMpFMJPqmO
 zZwA8vKhlWEgWPbft/n4aJdElnT2GH4FI6BT7oa/SW25Hm8tDUsg2FftzLHsnLkCMLmuuzfkNEs
 1JoVSQEhvXjEZeqmKvIn6MqF0bLapix6ee4lJ4TPBn2GEKsLzDtmVBi/iUsEeyHULaWTMQluEVb
 HvAnE2EzcRayJmip2kEnBsM/kbDu9gAJzd89H4NraxzbFJ0cSqpDJpKzp17f2JNKCydG63PLRrT
 WEZsbFpskOJpyoEch2IUAF8Xkt6vlWcGIoOC+7TxLj9MCQ09qGWef80AbSeKrj6ACC8LWasotCY
 pHAoIB2sd/8NwovfG9Zl8lXQOdugjrotTv/Cs+ETQdPAoEporgyEY2LETwKJ39tkg94qJ8uqr2V
 9udxMnNRxsvXMUVPTYQ==
X-Proofpoint-ORIG-GUID: _Rq_V0qcCFlzjZ1JtNXv0Hy9bi0wdeWV
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAyNyBTYWx0ZWRfXwi5soLApqB50
 YTEYltZrHoK53mYsMWWRUK4wknipTvq2v143aejvZpZtuw7IreFVyaPBlPS6ARg3ycnRuw65KuH
 DhHoVmq2UOfTPxlEQfslwh/Rj+7OoPk=
X-Authority-Analysis: v=2.4 cv=a5elZkSF c=1 sm=1 tr=0 ts=6b1a4df4 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=uAbxVGIbfxUO_5tXvNgY:22 a=VwQbUJbxAAAA:8
 a=n_n1FIKC7Yi34TtOuFYA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 malwarescore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0
 clxscore=1011 impostorscore=0 priorityscore=1501 adultscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100027
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 04 Dec 2026 10:31:50 +0800, Pengpeng Hou wrote:
> The KM82xx board pin table omits the CPM I2C pin setup for a modular
> I2C_CPM driver. The later controller driver still needs the board's
> open-drain pin configuration.
> 
> Include those pin entries for both enabled settings. Do not change the
> pin configuration of other boards.
> 
> [...]

Applied to powerpc/next.

[1/1] powerpc/82xx: km82xx: use IS_ENABLED(CONFIG_I2C_CPM)
      https://git.kernel.org/powerpc/c/080fbcbf0f64d49e6e3d76816b84c41c41cb3c88

cheers

