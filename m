Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 314EE606A31A
	for <linuxppc-dev@archiver.kernel.org>; Tue, 22 Dec 2026 17:23:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=xenosoft.de header.i=@xenosoft.de header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=XNz7CS9j;
	dkim=pass header.d=xenosoft.de header.i=@xenosoft.de header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=lC93uUya
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jv25G3N4zz3bTf;
	Wed, 23 Dec 2026 04:22:58 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip=85.215.255.82 arc.chain=strato.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797960178;
	cv=pass; b=EVCW3QqZkCX8nw3PEl/NeE2atsT/rSWcOHcet0VemuMIjEXJL9SnKZXMcNinYGQ75B+6HbpmCqM0Rsk7HzWGQ9pwX8z91R+BmKKjlApqSKewbvMYcPP51cCWsbH3sqZLvYXCpVQRlkeenb6YC9ZOEXrIyeTRLbplla+jzvrJRaImY+Ol6SsdLUZ0OI2sqjFzdKyixgmZcLU/wGjHZa4784VQk71tAOnQ4liGlKDOgYcxulAsf2dGa8byDH3+Bog4rLUCzswl3mdejMHdPvmgw+Yqf9Tz2XU4Re+aOdk5/5+VqkHJOBgudww4NY/7W2VVqL+ObS8G+GA7BRlJGpqLIQ==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797960178; c=relaxed/relaxed;
	bh=tm7EOpjFeo3g1s8MYWeInxLDoATWgyIU3TdQ9PXvgHA=;
	h=Subject:To:Cc:References:From:Message-ID:Date:MIME-Version:
	 In-Reply-To:Content-Type; b=OHFkhzz+SgRh0/eBYTwVw4qsEut0370Bd/EdrE4iB6BDlZ3QmlVYb8iCYwYj6kQpG8wypXrCfchaFGB8Rus3uXRrh4hkOhNeZ6gOHkC+JVEK30lz/2bMiwyOrGxypL2WhLTpHOo3qLMI5EaxUgdIkUWAHG+GHqQMg4pkm8pV3d8ZwpdBvKebVmgimIcO/DzP2TDOBIAHuZA6axfYBNu2TXOyiQ9uYHUYATQy+l5/+uFCnUfZyXqc0SSEopsgwggpPwanIEEnLmOR+s9SC7NmRy+yOMay1xPIS5hpIuy1vTCA4L5oGZN84Th0/08C3+s7s3V0tdw0cV4LrgNcXlBFMA==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=xenosoft.de; dkim=pass (2048-bit key; unprotected) header.d=xenosoft.de header.i=@xenosoft.de header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=XNz7CS9j; dkim=pass header.d=xenosoft.de header.i=@xenosoft.de header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=lC93uUya; dkim-atps=neutral; spf=pass (client-ip=85.215.255.82; helo=mo4-p02-ob.smtp.rzone.de; envelope-from=chzigotzky@xenosoft.de; receiver=lists.ozlabs.org) smtp.helo=mo4-p02-ob.smtp.rzone.de
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=xenosoft.de
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=xenosoft.de header.i=@xenosoft.de header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=XNz7CS9j;
	dkim=pass header.d=xenosoft.de header.i=@xenosoft.de header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=lC93uUya;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.helo=mo4-p02-ob.smtp.rzone.de (client-ip=85.215.255.82; helo=mo4-p02-ob.smtp.rzone.de; envelope-from=chzigotzky@xenosoft.de; receiver=lists.ozlabs.org)
Received: from mo4-p02-ob.smtp.rzone.de (mo4-p02-ob.smtp.rzone.de [85.215.255.82])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jv2592YT7z30Yb
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 23 Dec 2026 04:22:50 +1100 (AEDT)
ARC-Seal: i=1; a=rsa-sha256; t=1797960125; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=JcypIgusQdqbKO8uO57vSiXnjs8Zuaaw3haITa2uSxFTQWx9uv/dNq5RCE2jQVU2DO
    2SyBiOvkvUFDOI/4WunZGuqTNuB3o6xOF+xkUY4gSTfu8l0W1XM7+jF2LR0qjXFn9tGE
    w6MAHqxbVuB56yOxW8E2a3/+m5bfTXyMTlXqwesXHkVSxGuQ41GksBR9x1GFuXAuFqi6
    ScuoOoLbPlPulDjZ2fKfJepO5uKB5okx4vXdViyfy+jl2pWvHNPv05Tw3TVdBXR+gRto
    rhvW59aQkP7hL3Pd+Ofzj1FkgiD/u0JVFDaLuvUtJ6rd4AMKifSPLAfQDNea4nFKZlnQ
    6YRw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1797960125;
    s=strato-dkim-0002; d=strato.com;
    h=In-Reply-To:Date:Message-ID:From:References:Cc:To:Subject:Cc:Date:
    From:Subject:Sender;
    bh=tm7EOpjFeo3g1s8MYWeInxLDoATWgyIU3TdQ9PXvgHA=;
    b=YBvS5XtLfyn5qqm9HYfOB9WvvOLr1/cZf6qVO5hjA8OzbZoO5z2f8XJ7CiVZH4BtJx
    7wx6J9XVzPK43Y6CQrbdw4sPFPWPelaot4Wkn6U4uhEtwwzHHCDQpLi/XImbkNz98eGL
    +Tx5UHPdwHSqtSv2pbApj8sL3vDeIlIKiSVWm9qzux0RpFrG9jLH/qC4ovmNW4PxlC0R
    uaHLwR9qib9nrwJrfjMr8vEF4UIaGsUUKVf84jR+GvhgjzITbq7yIVkQhxxf4V+YH4XU
    7Tax+LW050M+U6SsvAwKi0XpbiCI6SKxxSdB1gHecQTA2n0bnBydUIp33IqQAY5F9NHh
    miLQ==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo02
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1797960125;
    s=strato-dkim-0002; d=xenosoft.de;
    h=In-Reply-To:Date:Message-ID:From:References:Cc:To:Subject:Cc:Date:
    From:Subject:Sender;
    bh=tm7EOpjFeo3g1s8MYWeInxLDoATWgyIU3TdQ9PXvgHA=;
    b=XNz7CS9jymaYRWKBpotDZgKP5UE0q1/CE6ZIsdf0Q9L5/PXBuMrVqBEtC3qnKwYgOR
    XynpGch63EfzAn9/KAKH2OwsXg9S+9Ypz89qKT+NIR5lPh77lA3Xas8v0HgNHIfDhb9c
    BcsF75LuKH70IAdxCTt9Ft0HjYGSgWHhuvYuEO18ZSdwdDvqkz4IAMhsQp4tNSb9C8X2
    v0wpnvubi64ecc0wCLK55gUXHyQQQfkahtCDdj9aajBGpHmYbFppBCs4BBkDTgzoGGSF
    sg47hlDiGwKVfMfjTet0/Ef8AmbOjQ58A6W8AlIgASZGnmzjDzmE4zVUVKvdkfvCdAVv
    +xpQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1797960125;
    s=strato-dkim-0003; d=xenosoft.de;
    h=In-Reply-To:Date:Message-ID:From:References:Cc:To:Subject:Cc:Date:
    From:Subject:Sender;
    bh=tm7EOpjFeo3g1s8MYWeInxLDoATWgyIU3TdQ9PXvgHA=;
    b=lC93uUya+5d3yAnPVMXrQ5tVwJYUpABQa/uBn1T7qbAtZw4kK5vwk5NPSmLxcLN4KC
    4cdMkGuel1WbMv1SW5CQ==
X-RZG-AUTH: ":L2QefEenb+UdBJSdRCXu93KJ1bmSGnhMdmOod1DhGN0rBVhd9dFr4thIFiqT9BURIS+l7B7g"
Received: from void-ppc.a-eon.tld
    by smtp.strato.de (RZmta 55.6.3 DYNA|AUTH)
    with ESMTPSA id e825d92BMHM3SLE
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Tue, 22 Dec 2026 18:22:03 +0100 (CET)
Subject: Re: [PATCH v4 0/9] cacheinfo, powerpc, sched: Move powerpc to generic
 cacheinfo
To: Erhard Furtner <erhard_f@mailbox.org>,
 Shrikanth Hegde <sshegde@linux.ibm.com>, Matt Turner <mattst88@gmail.com>,
 Anatolij Gustschin <agust@denx.de>, oss@buserror.net,
 Geoff Levand <geoff@infradead.org>, glaubitz@physik.fu-berlin.de,
 chris.packham@alliedtelesis.co.nz, joakim.tjernlund@infinera.com
Cc: maddy@linux.ibm.com, linuxppc-dev@lists.ozlabs.org,
 linux-kernel@vger.kernel.org, gregkh@linuxfoundation.org, rafael@kernel.org,
 dakr@kernel.org, johan@kernel.org, driver-core@lists.linux.dev,
 mingo@kernel.org, peterz@infradead.org, tglx@kernel.org,
 sudeep.holla@kernel.org, christophe.leroy@csgroup.eu,
 kprateek.nayak@amd.com, srikar@linux.ibm.com, tim.c.chen@linux.intel.com,
 yu.c.chen@intel.com, ritesh.list@gmail.com, jhladky@redhat.com,
 blum@kernel.org, venkat88@linux.ibm.com, samir@linux.ibm.com,
 "R.T.Dickinson" <rtd2@xtra.co.nz>, mad skateman <madskateman@gmail.com>,
 Damien Stewart <hypexed@yahoo.com.au>, Christian Zigotzky <info@xenosoft.de>
References: <20261214104354.200832-1-sshegde@linux.ibm.com>
 <CAEdQ38H8Uup076EdfXWiwi_KzSVFgwcQWpKUvjNZpn3G=F0OuA@mail.gmail.com>
 <b5e03a92-9da1-4f45-8e94-05549879a920@linux.ibm.com>
 <6b2e84f1-bda4-4e20-9cee-47eefb16f025@mailbox.org>
 <6e71dd95-fe47-479f-844c-f51cfc35ae2a@linux.ibm.com>
 <05c13b2a-32f7-4534-8c50-4157af441880@mailbox.org>
From: Christian Zigotzky <chzigotzky@xenosoft.de>
Organization: A-EON Open Source
Message-ID: <ad446914-9ada-d053-f54b-6e88bec43740@xenosoft.de>
Date: Tue, 22 Dec 2026 18:22:03 +0100
X-Mailer: Warpzilla/35.0.3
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
In-Reply-To: <05c13b2a-32f7-4534-8c50-4157af441880@mailbox.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Tested on an AmigaOne X5000/40 (P5040/e5500):

Architecture:                ppc64
   CPU op-mode(s):            32-bit, 64-bit
   Byte Order:                Big Endian
CPU(s):                      4
   On-line CPU(s) list:       0-3
Model name:                  e5500
   Model:                     1.2 (pvr 8024 0012)
   Thread(s) per core:        1
   Core(s) per socket:        4
   Socket(s):                 1
Caches (sum of all):
   L1d:                       128 KiB (4 instances)
   L1i:                       128 KiB (4 instances)
   L2:                        2 MiB (4 instances)
   L3:                        2 MiB (1 instance)
Vulnerabilities:
   Gather data sampling:      Not affected
   Ghostwrite:                Not affected
   Indirect target selection: Not affected
   Itlb multihit:             Not affected
   L1tf:                      Not affected
   Mds:                       Not affected
   Meltdown:                  Not affected
   Mmio stale data:           Not affected
   Old microcode:             Not affected
   Reg file data sampling:    Not affected
   Retbleed:                  Not affected
   Spec rstack overflow:      Not affected
   Spec store bypass:         Not affected
   Spectre v1:                Mitigation; __user pointer sanitization
   Spectre v2:                Mitigation; Branch predictor state flush
   Srbds:                     Not affected
   Tsa:                       Not affected
   Tsx async abort:           Not affected
   Vmscape:                   Not affected

