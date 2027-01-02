Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 438BF606A31F
	for <linuxppc-dev@archiver.kernel.org>; Sat,  2 Jan 2027 14:31:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bydra.dev header.i=@bydra.dev header.a=rsa-sha256 header.s=x header.b=geVJ2qrY
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4k1jmg2CKcz3bjG;
	Sun, 03 Jan 2027 01:31:47 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=136.175.108.57
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798897733;
	cv=none; b=hRr/o2wLvOZAehZX40UOJ1m5bJi0m+dSOLQbJk8CFNC/OZ8AiJZUN2hJ4I/RAemIWHR3Vd+a05xgtNhP3cIVBeoET0BIEPEX5vzPwVgOXrm/1mKZD/iUaGhJQ7GiQuqpSUWHtt1znxi0sXBsr49SjaF7Aj1/d6AUfKMYCCx4pkKjXOyY6509ax3C8n7o2TMezJsLOMX7E/yv8iG0rwndda0N73CoPkwqxUhkSptSyRBwCPan+wSu5Yi7CXttCb7OqDR0/dESvb8ipJXKoK1LpXorVxnb2dvmWyF5Cijmmrp8TPofvTLBXe1kfuuoCbjOeOq2IWtkC2Td3wlPwTW3dw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798897733; c=relaxed/relaxed;
	bh=4SqrWaIHOZVL4sG6xHOomlXfuhAEqBI3vVYFUfVDz9o=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=Wiy9FHnKuDYPi7HY5anvWiKdDbgtpkXu3gXjwa0/N37a69+Vk8k7GtWUaVd7uV7yRr7bFQJWZxz9CBVL6aC6hux6PuAtoskw36VOQWX8aB62IYW+t1SdKO7JVOg7im3aDUxq52V+hAGKlod0r3ZQ2u6WE8lATiOlLnBBtsHipA3Ld9+sfZOqOkGjgPgBwreMGMXTVcKdCon9Do0KDEPv0yBYClAd9qj0syx1Q1jheZHOwSuTV+cQfvjjWZ43dRaId3yYwJ6JkVkAPQ0iW0VA7e+2oG7fMTGNoGsExHYzId4MGrzFNHYG7JWeuT0hXmO1FhZBLymH5xd7hWH6Z8zgnQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=bydra.dev; dkim=pass (2048-bit key; secure) header.d=bydra.dev header.i=@bydra.dev header.a=rsa-sha256 header.s=x header.b=geVJ2qrY; dkim-atps=neutral; spf=pass (client-ip=136.175.108.57; helo=mail-108-mta57.mxroute.com; envelope-from=oss@bydra.dev; receiver=lists.ozlabs.org) smtp.mailfrom=bydra.dev
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=bydra.dev
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; secure) header.d=bydra.dev header.i=@bydra.dev header.a=rsa-sha256 header.s=x header.b=geVJ2qrY;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=bydra.dev (client-ip=136.175.108.57; helo=mail-108-mta57.mxroute.com; envelope-from=oss@bydra.dev; receiver=lists.ozlabs.org)
X-Greylist: delayed 308 seconds by postgrey-1.37 at boromir; Sun, 03 Jan 2027 00:48:52 AEDT
Received: from mail-108-mta57.mxroute.com (mail-108-mta57.mxroute.com [136.175.108.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4k1hq83GKXz2yQG
	for <linuxppc-dev@lists.ozlabs.org>; Sun, 03 Jan 2027 00:48:51 +1100 (AEDT)
Received: from filter006.mxroute.com ([136.175.111.3] filter006.mxroute.com)
 (Authenticated sender: mN4UYu2MZsgR)
 by mail-108-mta57.mxroute.com (ZoneMTA) with ESMTPSA id 1a2d6a4452a000b42b.006
 for <linuxppc-dev@lists.ozlabs.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Sat, 02 Jan 2027 13:43:39 +0000
X-Zone-Loop: 123b88626706bca77ab9c5131ef7b009ab6706299c7c
Received: by filter007.mxroute.com (Postfix) id 4k1hj625WRzWZgh;
	Sat, 02 Jan 2027 13:43:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=bydra.dev;
	s=x; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Date:
	Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID; bh=4SqrWaIHOZVL4sG6xHOomlXfuhAEqBI3vVYFUfVDz9o=; b=geVJ2q
	rYxMewROBUTdKfAsUbrl+c/B7h+9XXLt5GPgncQktguW3OVMrTu3VQM6m0Qf7u0onnACO+jXOpHuH
	76yEmiD/cAYROc8zwKLGtIDS3CPcFbiiVUSYmvsD9CFYU9W7r2IxAEnCdMMoF+pMYAAFd4YTwe96v
	9WdjI3UJtHM9vX7EnE/OB3PXtHlEr4IEuUDTFFSRW4iYnpoh1YoOw5Eg9lRchrwrmNtmrKcfQp3s8
	Szr5CCIAT2VOO5yqnsrJZQ16BNai6uDHQyRjD1bkLRX/yDSP1ftXOfJk6Wzd4Pjteh2XoOU8Nr7Pv
	YjypJPL3PfId/j0HLchlBtcx6DoQ==;
Received: from submission.mxroute.com
	by sunfire.mxrouting.net with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.2)
	(envelope-from <oss@bydra.dev>)
	id 1xjzOS-00000001lDu-2SvH;
	Sat, 02 Jan 2027 14:43:37 +0100
From: Dra <oss@bydra.dev>
To: Rob Herring <robh@kernel.org>,
	Saravana Kannan <saravanak@kernel.org>
Cc: Marek Szyprowski <m.szyprowski@samsung.com>,
	Oreoluwa Babatunde <oreoluwa.babatunde@oss.qualcomm.com>,
	Wandun Chen <chenwandun1@gmail.com>,
	Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	linuxppc-dev@lists.ozlabs.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] of: reserved_mem: Reserve /memreserve/ entries before allocating memory
Date: Sun,  3 Jan 2027 00:43:26 +1100
Message-ID: <20270102134327.12614-1-oss@bydra.dev>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20270102032634.92576-1-oss@bydra.dev>
References: <20270102032634.92576-1-oss@bydra.dev>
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
Content-Transfer-Encoding: 8bit
X-Authenticated-Id: oss@bydra.dev
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

I found a setup that hits the reserved_mem array case of this patch
(aa05faf81583) without a made-up device tree: kdump on powerpc. For
Madhavan and linuxppc-dev, whom I am adding, the patch is here:
https://lore.kernel.org/all/20270102032634.92576-1-oss@bydra.dev/

With kexec_file_load(), a ppc64 kdump kernel gets all memory from 0 to
the end of the crash kernel area as usable memory
(get_usable_memory_ranges()). Only a /memreserve/ entry keeps it away
from the crashed kernel's memory below that area, and the entry starts
at 64 KiB (setup_new_fdt_ppc64()). With 64 KiB pages, the default on
Book3S 64, memblock skips the first page, so the reserved_mem array
goes to 0x10000, the start of that memory. With 4 KiB pages it goes to
0x8000, inside the first 64 KiB, which are backed up.

QEMU powernv9 with its own skiboot, which creates seven reserved-memory
regions, mainline f69035c81d74, crashkernel=256M, kdump kernel with
memblock=debug (lines shortened):

  memblock_alloc_try_nid_raw: 280 bytes ... fdt_scan_reserved_mem
  __memblock_reserve: [0x0000000000010000-0x0000000000010117] ...
  ...
  __memblock_reserve: [0x0000000000010000-0x0000000007ffffff] ...

The first reservation is the array. The second is the /memreserve/
entry, made afterwards by early_init_fdt_scan_reserved_mem().

239 bytes of the crashed kernel's text, from do_IRQ+0xb0 on, had
changed by the end of the boot. They would be wrong in the vmcore.

With the patch, the array goes to 0x88f0000, inside the crash kernel
area, and those bytes stay as they were.

v7.4 should not be affected, because its array is static during the
scan. kexec-tools sets up the same layout for kexec_load(). I only read
both, and ran nothing on real hardware. As with the patch, I used an AI
coding assistant (Claude Code).

One side effect that I missed: MIPS reserves its kernel image only
after the scan, so memblock still sees it as free. On Malta the three
/memreserve/ entries cover all memory below the kernel. With a
/reserved-memory node added, the patch therefore moves the array from
0x1000, inside an entry, to _text, and a dynamically placed region of
64 KiB from 0x1040 to _text + 0x40. The first 1 KiB of the image is
unused, which is enough for an array of 51 regions on a 32-bit kernel.
With 60 regions the array overwrites kernel code, and the dynamic
region lies on kernel code in any case. malta.dts has no
/reserved-memory node, and I know of no affected board. Reserving the
image before the scan avoids all of this. That belongs in the MIPS
code, and I sent a patch for it:
https://lore.kernel.org/all/20270102134009.49893-1-oss@bydra.dev/

If you want this in the changelog, I can send a v2.

Thanks,
Dra

