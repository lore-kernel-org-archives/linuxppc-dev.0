Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B71FB606A337
	for <linuxppc-dev@archiver.kernel.org>; Tue, 22 Dec 2026 02:58:01 +0000 (UTC)
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jtfvD326lz3bTf;
	Tue, 22 Dec 2026 13:58:00 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=159.226.251.25
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797908280;
	cv=none; b=U9wcBtB+rWvM3UksiRO4xRHWij6Z+tTuvDv8oC5qaFdrax7vLIdntnkY3EkPHoAlIkzXnBQllgj4yUl1xPZW5NC3sBEB1OhJ8fK2kkhQhwmc6llma3C8KnAKcct0H9E+cTUjq7FIIFRnlXRhlVrJRbvwf0C83kwF8HJJ5wzbvI16ZTGNwWt/yPXQCgP6Lukyiu7MSck3sb77swaKTUsA1eVAqqQOpfoCKofcPtPzdoShs03g8ohpF6CPQNK3ogmBSdCLChoUsT+k0kvNVqXxbJn6iT7yaeWWhy6hDkgG9ylVvz8vSkoycwZp1juicuxn7jYgVREzEoNvzE3BHENEHQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797908280; c=relaxed/relaxed;
	bh=NTyQwgqKuw9N4ZNGpsW+AiQL4S7P1jqciot8aHZlytg=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:MIME-Version; b=MS4yeVR0wrOwrDXuH7g00u+bkZ8C1pbbJU0ER0RsUf3UAG/QikOLIsemlQwUHUmy0n/Uq6MyNlPm6DiG7Zxip6HI4jECrX1bb5wL/gTsjhuHyPUxVH9YWzg9nXARZYWTBFllHZmAOmG2ERYvbE6YOYMbgAiehf1nrGo5M6zoZOgeRFcUPExAlz4hUVaLuUbMgLFUhGQE86O/1tUDArEncpKuvFGwVMl5Cr3eWKfCHSum3PUyI7dBWMwU1G2WUHcPhBK65i2FJjgznltuMNGuQCXI/VDsAm7fH9GK8Uwu+OYWsOLEvFZXYF3Gf9DbPnOTAPU8+s+ugI/m8v3aZQ/ovQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=otcaix.iscas.ac.cn; spf=pass (client-ip=159.226.251.25; helo=cstnet.cn; envelope-from=wangyang25@otcaix.iscas.ac.cn; receiver=lists.ozlabs.org) smtp.mailfrom=otcaix.iscas.ac.cn
Authentication-Results: lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=otcaix.iscas.ac.cn
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=otcaix.iscas.ac.cn (client-ip=159.226.251.25; helo=cstnet.cn; envelope-from=wangyang25@otcaix.iscas.ac.cn; receiver=lists.ozlabs.org)
Received: from cstnet.cn (smtp25.cstnet.cn [159.226.251.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jtfvB4YKKz30hg
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 22 Dec 2026 13:57:56 +1100 (AEDT)
Received: from [127.0.1.1] (unknown [124.16.137.194])
	by APP-05 (Coremail) with SMTP id zQCowADXN0EZ5ylr3nmSAA--.12527S20;
	Tue, 22 Dec 2026 10:57:48 +0800 (CST)
From: Yang Wang <wangyang25@otcaix.iscas.ac.cn>
To: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
Cc: Madhavan Srinivasan <maddy@linux.ibm.com>, Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>, linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] powerpc/boot: add "memory" clobber to MMIO helpers in io.h
Date: Tue, 22 Dec 2026 02:54:20 +0000
Message-ID: <179790806015.1290947.16030829927055409107@otcaix.iscas.ac.cn>
In-Reply-To: <e62accdb-6961-467b-814b-85489df2b09d@kernel.org>
References: <179784542786.438758.15642953234060751385@otcaix.iscas.ac.cn> <e62accdb-6961-467b-814b-85489df2b09d@kernel.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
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
X-CM-TRANSID:zQCowADXN0EZ5ylr3nmSAA--.12527S20
X-Coremail-Antispam: 1UD129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UjIYCTnIWjp_UUUOh7k0a2IF6F4UM7kC6x804xWl14x267AK
	xVWrJVCq3wAFc2x0x2IEx4CE42xK8VAvwI8IcIk0rVWrJVCq3wAFIxvE14AKwVWUJVWUGw
	A2048vs2IY020E87I2jVAFwI0_JF0E3s1l82xGYIkIc2x26xkF7I0E14v26ryj6s0DM28l
	Y4IEw2IIxxk0rwA2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Gr0_Xr
	1l84ACjcxK6xIIjxv20xvEc7CjxVAFwI0_Cr0_Gr1UM28EF7xvwVC2z280aVAFwI0_Gr0_
	Cr1l84ACjcxK6I8E87Iv6xkF7I0E14v26r4UJVWxJr1lnxkEFVAIw20F6cxK64vIFxWle2
	I262IYc4CY6c8Ij28IcVAaY2xG8wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8I
	cVAFwI0_Jr0_Jr4lYx0Ex4A2jsIE14v26r1j6r4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjc
	xG0xvEwIxGrwCY02Avz4vE14v_Gr1l42xK82IYc2Ij64vIr41l4c8EcI0Ec7CjxVAaw2AF
	wI0_JF0_Jw1l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s
	026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r126r1DMIIYrxkI7VAKI48JMIIF
	0xvE2Ix0cI8IcVAFwI0_Gr0_Xr1lIxAIcVC0I7IYx2IY6xkF7I0E14v26F4j6r4UJwCI42
	IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Gr0_Cr1lIxAIcVC2z280
	aVCY1x0267AKxVW8JVW8JrUvcSsGvfC2KfnxnUUI43ZEXa7IU8s0ePUUUUU==
X-CM-SenderInfo: 5zdqw5xdqjjk46rwut1l0ox2xfdvhtffof0/
X-Spam-Status: No, score=-4.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Christophe,

Thanks for the context. My patch assumed callers relied on the same
compiler ordering around in_*()/out_*() as
arch/powerpc/include/asm/io.h. If boot/io.h does not promise ordering
for surrounding accesses and the twi/isync sequence itself is a
historical remainder, I am happy to drop this patch.

Regards,
Yang Wang


