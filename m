Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B4F6606A338
	for <linuxppc-dev@archiver.kernel.org>; Tue, 22 Dec 2026 02:58:02 +0000 (UTC)
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jtfvD39Bdz3bZs;
	Tue, 22 Dec 2026 13:58:00 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=159.226.251.25
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797908280;
	cv=none; b=fFPiNyiosM4Ec8vcfS59r3ALbhv5FLu2hubL9TTUz7M7DSDypbE60To3gS+K/W0VTynoGfiiKPbf5iRe/WOAqQ5HOd8quxxbT3gA56kSfz5pXpNR8OxtP/XueEmQnBKVGRbX9ThAN0jofFVxnFRZNfs/Ujo2UR5Rvcvyoow/vzV3fQzjn6xT2ipmTFzsEBunplHUMZr+DLjgS2n+9EFwQJKE26OhPauhF0h0mJ6jp+e9rFAAumgm9dpz7zXm+UJbI9XAKhoG8D5A3XcGJMM61+zbR398FDm7aa125xp9p/8gJzAWTkONseWiG+unaXdoJNy42wvMeyEbNNbVKcfDHA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797908280; c=relaxed/relaxed;
	bh=jIYk5envhJk9NVklPjj5P3tNW/AqflS6T7fRbg6PVOE=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:MIME-Version; b=PV94JExHR82zXHvrbevK5TJgth0oRz/h0PjyUef2Uge7vUXs2HBzoY7GE7chL+N+PiM66+DhJT9fz6ECSUC6FhX7HaQSIIsghLCEgayV4B4VKZ9XUBM7E9N2EC+xcfZmjkhOjrB9RbJBEYgSHiKCzP78Hw4XraVHSzliPGgKLu08Ld+Xixz9+cSoEnhYI/Bsk1hErkkQk8ftLi+yRvZwEsvNsqulb8DdrIiEB3BgqPRqSf7YntgPtRiUU7k05pOZnEXgUhCmrYkBOmjGldTV6G3R/xuxl8sKplnrg/9cGREbwIZdrS2Tvgzohrp1wTt6q8YgzJIFPyj1cQ+F/NTYbA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=otcaix.iscas.ac.cn; spf=pass (client-ip=159.226.251.25; helo=cstnet.cn; envelope-from=wangyang25@otcaix.iscas.ac.cn; receiver=lists.ozlabs.org) smtp.mailfrom=otcaix.iscas.ac.cn
Authentication-Results: lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=otcaix.iscas.ac.cn
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=otcaix.iscas.ac.cn (client-ip=159.226.251.25; helo=cstnet.cn; envelope-from=wangyang25@otcaix.iscas.ac.cn; receiver=lists.ozlabs.org)
Received: from cstnet.cn (smtp25.cstnet.cn [159.226.251.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jtfvB4W4zz30Yb
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 22 Dec 2026 13:57:56 +1100 (AEDT)
Received: from [127.0.1.1] (unknown [124.16.137.194])
	by APP-05 (Coremail) with SMTP id zQCowADXN0EZ5ylr3nmSAA--.12527S21;
	Tue, 22 Dec 2026 10:57:49 +0800 (CST)
From: Yang Wang <wangyang25@otcaix.iscas.ac.cn>
To: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
Cc: Madhavan Srinivasan <maddy@linux.ibm.com>, Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>, linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] powerpc/code-patching: add "memory" clobber to cache-sync asm
Date: Tue, 22 Dec 2026 02:54:20 +0000
Message-ID: <179790806015.1290947.657587762320126471@otcaix.iscas.ac.cn>
In-Reply-To: <f67fb7ce-ee17-4b9a-b02e-f7c751219bcc@kernel.org>
References: <179784542787.438758.5085458909128796548@otcaix.iscas.ac.cn> <f67fb7ce-ee17-4b9a-b02e-f7c751219bcc@kernel.org>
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
X-CM-TRANSID:zQCowADXN0EZ5ylr3nmSAA--.12527S21
X-Coremail-Antispam: 1UD129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UjIYCTnIWjp_UUUOh7k0a2IF6F1UM7kC6x804xWl14x267AK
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
	aVCY1x0267AKxVW8JVW8JrUvcSsGvfC2KfnxnUUI43ZEXa7xRZGYLUUUUUU==
X-CM-SenderInfo: 5zdqw5xdqjjk46rwut1l0ox2xfdvhtffof0/
X-Spam-Status: No, score=-4.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Christophe,

Thank you for pointing out the existing patch and linuxppc issue 480.
Please disregard my duplicate submission.

Regards,
Yang Wang


