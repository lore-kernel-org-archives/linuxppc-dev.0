Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92FB0606A333
	for <linuxppc-dev@archiver.kernel.org>; Wed, 23 Dec 2026 04:29:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=RLIHSpv0
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jvJtr1M5Tz2yQl;
	Wed, 23 Dec 2026 15:29:56 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798000196;
	cv=none; b=KYUNKxS6UsSFjeoXSy4kDIJDyjOOzUCAxrY5oQAE4kY38fDupgkOrJ1WMnkJ/TqfRBtG2yEj7HJgu0bDEGe+gKugYtsunbTvNUiS805QwEM9cHGvSmN6OxBk4CQTCLzGo5UuVircB0FSNgt3rnW+uR0s2Z7qujJXpRuX3QGJV7RYP7Ol5ffsKjRLm8fMKyCxc3TQju95JGXCYRgAVwxvNJfmwQiLvCGLpDWvjYvJNBckTmTGPp8vu0fzbRf3c/hJ38JQf0ahfoAvRezqZb4aBnUUJkYeCbbJfgJ/rmbiSrswaR7qcw5nwyoh+08dUO+98LkSbdMnDyycpCclYArMGA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798000196; c=relaxed/relaxed;
	bh=6I8BecEPp2T8de2307Luve73H4CvlUvTjNKO5HZ3wIY=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=GLfTKWpEejg76c0vKOKjYGnVZprVnYYzLPwqxihuol7EQCkQA2w5FOipo8zTc1q5mrZ5YfsVOAk/lP10Ip304JAnSkL7SCECKGL8NbLZaWWq/FNvSJNmcVoOfnG4ls19JJr4WwGhGAYHriR/CYERE5DKuChT/GZcchJo6l0by4vxtMlrtypEqSvz4+fi4bOXmFmiRsjtc/yG2k98TFiAHa+RDehKoqwHDAc+1ZD4PtgRj0ZRKmA/VBxPFVvsuI1sckB955UrIeEtU/EZ1btY8A+SRkJbtKCBC5KmvIDXzt0vWVhdGWaV5Gn2t6R04G/GDtMqOw9OEMGb6Fy7DetmIg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=RLIHSpv0; dkim-atps=neutral; spf=pass (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=srikar@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=RLIHSpv0;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=srikar@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jvJtq31MBz2yQJ
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 23 Dec 2026 15:29:55 +1100 (AEDT)
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN42LRp2395300;
	Wed, 23 Dec 2026 04:29:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:reply-to:subject:to; s=pp1; bh=6I8BecEPp2T8de2307Luv
	e73H4CvlUvTjNKO5HZ3wIY=; b=RLIHSpv0UCrNYEZ7HIGkQOojTrUHyIYO4osEr
	FK35KctNzWOJ862MQBbZSPnXqp8/Eeg/CmonrnIhbwIaoVR3jDkNEaO1iPgKo0kO
	jdSY3yaZ2RQZ3WJTJ+hpj8FtdOw2MRnq2bppVXYRvLlAUQTKz6FVRg66VLA/0fZk
	Ap/9zYKwpvw5YIjN4R+zdwm5js75Ujy4zLYcJIlPUjW1nAtrDpvOH+cjdIAyt8ls
	F0pFv9Y8IQqijA///6EVTwc+LLR8b4YV7X+8bQrrwpOYCeF18cgyjaZq1hJ8iFTO
	+GHx6LcDMYt3+GbAvyVXBYbUufB7QX1EH1vhID1zZYFEoImgg==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jnkmkgfdr-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 23 Dec 2026 04:29:44 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN44DEP1641510;
	Wed, 23 Dec 2026 04:29:44 GMT
Received: from smtprelay04.wdc07v.mail.ibm.com ([172.16.1.71])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jqswtjbe1-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 23 Dec 2026 04:29:44 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com [10.241.53.102])
	by smtprelay04.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BN4TghA63832524
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 23 Dec 2026 04:29:42 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 0B2C05805A;
	Wed, 23 Dec 2026 04:29:42 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id F19295803F;
	Wed, 23 Dec 2026 04:29:38 +0000 (GMT)
Received: from linux.ibm.com (unknown [9.126.150.29])
	by smtpav03.dal12v.mail.ibm.com (Postfix) with SMTP;
	Wed, 23 Dec 2026 04:29:38 +0000 (GMT)
Date: Wed, 23 Dec 2026 09:59:37 +0530
From: Srikar Dronamraju <srikar@linux.ibm.com>
To: Shrikanth Hegde <sshegde@linux.ibm.com>
Cc: maddy@linux.ibm.com, linuxppc-dev@lists.ozlabs.org,
        christophe.leroy@csgroup.eu, linux-kernel@vger.kernel.org,
        ritesh.list@gmail.com, npiggin@gmail.com, mpe@ellerman.id.au
Subject: Re: [PATCH 09/11] powerpc: Cleanup stale comments in __cpu_die
Message-ID: <aytOMf2031ewNK39@linux.ibm.com>
Reply-To: Srikar Dronamraju <srikar@linux.ibm.com>
References: <20261222133726.206675-1-sshegde@linux.ibm.com>
 <20261222133726.206675-10-sshegde@linux.ibm.com>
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
In-Reply-To: <20261222133726.206675-10-sshegde@linux.ibm.com>
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-GUID: 0ZZQJlEVGN7P41Prc3AfCkucc9W8ulLE
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAxNSBTYWx0ZWRfX8e75DKjaTWmE
 8qujWrarnuDtFofPHlRUeZESfaFIxJrO3ZELzilk8quRoc1W7NRLc3JP6cT1kiL8OI9/JXr21KU
 WDJ9ScIKj+NZrvjdSFX9Gjz0BL8DrAU=
X-Proofpoint-ORIG-GUID: c21fAwfm7o2v8CCZvZUKQbX6Zxkt1iHv
X-Authority-Analysis: v=2.4 cv=W5mtxhWk c=1 sm=1 tr=0 ts=6b2b4e39 cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=8nJEP1OIZ-IA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=RzCfie-kr_QcCd8fBx8p:22 a=VnNF1IyMAAAA:8
 a=fL41fln0xjgCEMaY6uMA:9 a=wPNLvfGTeEIA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAxNSBTYWx0ZWRfX61O5BbiNefOx
 INuP5U2EJwG+Gq7MW5khpVvFInvpuXyzooUaeLGXj+x72/SyDgkbkLlCyn0LXkDiv/6C9v7FCwL
 pCXsooyn7ffrQ+zhLC1/hh5KjuQJqweoMErE4TPAdQSBDlFZzr83SQg8rR2twkfaQnDT7vI25Rt
 aTw6T6KEat89FNe4hfCrSHI4LfflIbXdd3EBau5EvzM+jOKKbYwkNJeDXGrjOa82rLjb7L7yQLW
 2m5zCuvEPf19z+hH0iuHHwGxYjyiQiILM7ExMeRT7qBxx+2syvt5YUXHSYYCfi7gNMVBpx0yky4
 IQjNuK6y8SjR0yKu7JoO+U34roVS0kkKGby0FIlL4sjA7wXOtahYO0p1MZahp5jRy6KrvixAHuO
 DjzXRHFTGFrbxF7Dez1nKgCW06oI7ruWDs60+jdVzs3J5pXoUPafrDojIMiZUOW9zjebr1p7ZRn
 XRB8WfPHuy0SsmztiYQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_02,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 impostorscore=0 priorityscore=1501 malwarescore=0
 adultscore=0 lowpriorityscore=0 spamscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230015
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

* Shrikanth Hegde <sshegde@linux.ibm.com> [2026-12-22 19:07:24]:

> idle_task_exit was removed as part of
> 879ebf19774f ("sched/hotplug: Remove unused idle_task_exit").
> 
> Comment around __cpu_die referrenced to it typo.
> Remove the stale comment.
> 
> Signed-off-by: Shrikanth Hegde <sshegde@linux.ibm.com>
> ---

Missed it when cleaning up idle_task_exit due to the typo.
Looks good to me.

Reviewed-by: Srikar Dronamraju <srikar@linux.ibm.com>
-- 
Thanks and Regards
Srikar Dronamraju

