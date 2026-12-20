Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B3CD606A31A
	for <linuxppc-dev@archiver.kernel.org>; Sun, 20 Dec 2026 22:51:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=w4YIy9GS
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jsxT91RjXz2yfR;
	Mon, 21 Dec 2026 09:51:25 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=80.241.56.152
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797807085;
	cv=none; b=CDdbwdc3kJMm+VbxiCzDkIoWWRTx+aOY7brkVe4r2ZJUZ4GwlW3TrJOQ6ZBOMH2Q7LCpWBScYmg1M6ynKaYbTxGN7ZpcCVu1LIW6Bk8LcQbuukNA6IRo14aeoaQ7FQ3VNkAq2RYSUMfI2jqBMjutkh9tSBuIbBCXgck29ZTAv/iVq4PSNf3VIDmfvST8JRxX2xr8YzOEA+LY2fd2Q2xSD+fz5amd1cv/gugFVcs5DaS+RikVsicmqwhOuHQeVVc6CdnXPzR/PQqUj3V22BL4b8iCih0/PReCVhYsq7rNYTRoLwjQttWGGmV/8I1yWg6mAXSdfdP3urOz8IVEUUJJkw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797807085; c=relaxed/relaxed;
	bh=rAQU0fZdFlFVzxgipCOVX9gMmL8Q+xOGAKCvzdBvFSA=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type; b=XdaBVrPv8XcPhJb4ICr6vd95pvDlyGTd5UvsaZNSW0/q6bqwOSe7KpaiHjkWlkAUdroeXLWP69PQEXBQ3NclsYW/+Hu50k8A/HYx28t2xm8SNsdcWs7vYnp/Thr10W+ub0TO+ir5v8J38rKmq3+MC47LbC3UM+/q8/0d5wHZwWpUEAM9IjbG6O8KDacMujEusJXRVpt+9kDLsb24UMcZB/m6KrDdBrwYPqkocKfqgJb8vWrbdzPgahaEPd00dA31+UBTI/Z4nvf7A84CKebU36iH9DVQf1rVY1XkW2zaFCyECc4E5MvIYk5DJO0SR1b7TmFZSC/F0xOL9qmFtwo1GQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org; dkim=pass (2048-bit key; secure) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=w4YIy9GS; dkim-atps=neutral; spf=pass (client-ip=80.241.56.152; helo=mout-p-102.mailbox.org; envelope-from=erhard_f@mailbox.org; receiver=lists.ozlabs.org) smtp.mailfrom=mailbox.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; secure) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=w4YIy9GS;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=mailbox.org (client-ip=80.241.56.152; helo=mout-p-102.mailbox.org; envelope-from=erhard_f@mailbox.org; receiver=lists.ozlabs.org)
X-Greylist: delayed 2065 seconds by postgrey-1.37 at boromir; Mon, 21 Dec 2026 09:51:24 AEDT
Received: from mout-p-102.mailbox.org (mout-p-102.mailbox.org [80.241.56.152])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bit raw public key) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jsxT82GLyz2yfN
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 21 Dec 2026 09:51:22 +1100 (AEDT)
Received: from smtp202.mailbox.org (smtp202.mailbox.org [IPv6:2001:67c:2050:b231:465::202])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-102.mailbox.org (Postfix) with ESMTPS id 4jsxT10s40zKm57;
	Sun, 20 Dec 2026 23:51:17 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1797807077;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=rAQU0fZdFlFVzxgipCOVX9gMmL8Q+xOGAKCvzdBvFSA=;
	b=w4YIy9GSLgmslJeWeCZOC+pEOWr1F3nSikKuxgMLcNhAxHoDVsorgd+WGjApc8V9jN+tKA
	iHGaiezOgj7NqdVhzm+xMjjhgLlKSOwFUHF6DNNTUhjbyD+o8KYnm4wyoEW6Pn6SqSQGR0
	umqpU7KCd32v9vuDuxO1zoLR7qcI/SoySldhT9s44JrHZyJD7C5XIgPwvn7x2zmH0Qestx
	Zn8m4CAXbV2miw9+Kw31UahtHQH0hFq7GZrwf7lunGSVpyaLiguyL8CTg4peF/WaZZTNuh
	hf5OCHUqCVAayDCpXo8tGXQE7/zdXN/lq5KjnyAKGQDpVKZ/Ndi+dDCRPp1mew==
Message-ID: <6b2e84f1-bda4-4e20-9cee-47eefb16f025@mailbox.org>
Date: Sun, 20 Dec 2026 23:51:12 +0100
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
Subject: Re: [PATCH v4 0/9] cacheinfo, powerpc, sched: Move powerpc to generic
 cacheinfo
To: Shrikanth Hegde <sshegde@linux.ibm.com>, Matt Turner
 <mattst88@gmail.com>, Christian Zigotzky <chzigotzky@xenosoft.de>,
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
 blum@kernel.org, venkat88@linux.ibm.com, samir@linux.ibm.com
References: <20261214104354.200832-1-sshegde@linux.ibm.com>
 <CAEdQ38H8Uup076EdfXWiwi_KzSVFgwcQWpKUvjNZpn3G=F0OuA@mail.gmail.com>
 <b5e03a92-9da1-4f45-8e94-05549879a920@linux.ibm.com>
Content-Language: en-US, de-DE
From: Erhard Furtner <erhard_f@mailbox.org>
In-Reply-To: <b5e03a92-9da1-4f45-8e94-05549879a920@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-MBO-RS-META: ajokfr4nm8te7iig65apri3st7pqq69n
X-MBO-RS-ID: 0252ff5aba3ba345176
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/17/26 07:03, Shrikanth Hegde wrote:
> Hi Matt, Thanks for trying it. Appreciated!
> 
> On 12/15/26 1:00 AM, Matt Turner wrote:
>> On Mon, Dec 14, 2026 at 5:44 AM Shrikanth Hegde 
>> <sshegde@linux.ibm.com> wrote:
>>> Please test this series on other PowerPC platforms, particularly those
>>> with different device-tree cache descriptions.

I tested the v4 series on top of v7.4 on my PowerMac G4 DP:

  # lscpu
Architecture:          ppc
   CPU op-mode(s):      32-bit
   Byte Order:          Big Endian
CPU(s):                2
   On-line CPU(s) list: 0,1
Model name:            7455, altivec supported
   Model:               3.3 (pvr 8001 0303)
   Thread(s) per core:  1
   Core(s) per socket:  1
   Socket(s):           2
   BogoMIPS:            83.78
Caches (sum of all):
   L1d:                 64 KiB (2 instances)
   L1i:                 64 KiB (2 instances)
   L2:                  512 KiB (2 instances)
   L3:                  4 MiB (2 instances)

The script shows FAILED with following output:

  # ./validate-cacheinfo.sh compare before after

Comparing cache sysfs values excluding id and uevent...
cache sysfs values excluding id and uevent: PASS

Comparing CPU online mask...
CPU online mask: PASS

Comparing CPU offline mask...
CPU offline mask: PASS

Comparing CPU possible mask...
CPU possible mask: PASS

Comparing CPU present mask...
CPU present mask: PASS

Comparing lscpu topology without cache IDs...
lscpu topology without cache IDs: PASS

Expected generic-cacheinfo additions:
   Before IDs:     0
   After IDs:      4
   Before uevents: 0
   After uevents:  8

Cache IDs exposed by generic cacheinfo:
CPU  INDEX   ID
0    index2  0
0    index3  0
1    index2  1
1    index3  1

Validating generic cache IDs...
ERROR: cpu0/index0 has no shared_cpu_list
ERROR: cpu0/index1 has no shared_cpu_list
ERROR: cpu1/index0 has no shared_cpu_list
ERROR: cpu1/index1 has no shared_cpu_list
Cache ID validation: FAILED

Informational files for manual inspection:
   before/lscpu-cache.txt
   after/lscpu-cache.txt
   before/lscpu-extended.txt
   after/lscpu-extended.txt

The lscpu CACHE column may legitimately change from contiguous
userspace-generated values to sparse kernel-provided cache IDs.

The new id and uevent files are treated as expected ABI additions
and are excluded from the compatibility diff.

Overall result: FAILED
  # cat before/lscpu-cache.txt
NAME ONE-SIZE ALL-SIZE WAYS TYPE        LEVEL SETS PHY-LINE COHERENCY-SIZE
L1d       32K      64K    8 Data            1  128                      32
L1i       32K      64K    8 Instruction     1  128                      32
L2       256K     512K    8 Unified         2  512                      64
L3         2M       4M    8 Unified         3 2048                     128
  # cat after/lscpu-cache.txt
NAME ONE-SIZE ALL-SIZE WAYS TYPE        LEVEL SETS PHY-LINE COHERENCY-SIZE
L1d       32K      64K    8 Data            1  128                      32
L1i       32K      64K    8 Instruction     1  128                      32
L2       256K     512K    8 Unified         2  512                      64
L3         2M       4M    8 Unified         3 2048                     128
# cat before/lscpu-extended.txt
CPU CORE SOCKET NODE L1d:L1i:L2:L3
   0    0      0    - 0:0:0:0
   1    1      1    - 1:1:1:1
  # cat after/lscpu-extended.txt
CPU CORE SOCKET NODE L1d:L1i:L2:L3
   0    0      0    - 0:0:0:0
   1    1      1    - 1:1:1:1

> So far, we haven't seen split L2 caches, Which sashiko was quite
> confident of.
> 
> Let me cc few mores folks in MAINTAINERS file and ones i see may have
> a different platform. Apologies in case i have missed anyone.
> 
> Feel free to shout at me if it breaks your system.
> 
> If i don't hear from anyone about split L2/L3 cache, i  plan to drop
> PATCH 4 "cacheinfo: Support higher level split caches"

Also tested the series with patch 4 reverted and the G4 still boots.

Regards,
Erhard

