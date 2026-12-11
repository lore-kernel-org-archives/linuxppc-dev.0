Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2598F606A325
	for <linuxppc-dev@archiver.kernel.org>; Fri, 11 Dec 2026 17:15:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cIv8IeK7
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jmGRq3r7Vz30Lw;
	Sat, 12 Dec 2026 04:15:35 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797009335;
	cv=none; b=iuZLIy4l2n/R3ClFA4Hw6ZgOl4sMBb9dXLNGzOcNdILNBZwQ3ZO3G2GRDocggzXj1ph6pWHAuSoFh211tKkezz0pspUkuLObuvRYcIi18uPAa96LOS3ylA4De0xKV1Fnl1yCxmIJiC9+AebKDVfaHRFVQMPG5jNcB8uVHh40NRtZsOg4xGcaR3a2Mb7FjKaSwxAugvlvyDCAuysg7O0TFktO44uYyXbraGqjDwf+Y4ImooWQIULyYC8rxh9XTX/YqQh9ld6XSY4i3V+jI0pyPYIAftxuW+Es36itK+tB9i/BEcty91JCaQ83UOd8/MS7ZxYgja9Ial9JAv+IW+duRw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797009335; c=relaxed/relaxed;
	bh=NWtxNyXyoRhkOND5DWfhfbHPprg517Pybb/6aX3LYCw=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type; b=Pymbk4o7AuzEyxgfY7lyjpluspEFYIeL//24YIx5QAuX7NhOv7kTf2ZYQCXi4UPyh/NlvonbufTkmS9NT/SwKkKD1lK3EDekHGI57O1l8z0Y2X1vkh4npKF4/XZ7MgWNnvWVTD/XE4g1wNXOPihjoZc1lh48TRI4feoKpLa5ODkj3R9wLkOK5iSMpBsumlZ24ih0fBh7N6yfOTPToHTnGB472tBAuqo7VMBVnmHdhcQz2752RAXeJliQiW3a5FPzT2qdcGiiKcMZXmx5KbHqwnNukgojsqFOiay6a93FkvrE3biW0Wr3B8jl4q9eWHq89iNpBAg9FatyQHqdm5d62Q==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cIv8IeK7; dkim-atps=neutral; spf=pass (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=lee@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cIv8IeK7;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=lee@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [IPv6:2600:3c04:e001:324:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jmGRp2wCdz2xjv;
	Sat, 12 Dec 2026 04:15:34 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A390063734;
	Fri, 11 Dec 2026 17:15:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F1B961F01568;
	Fri, 11 Dec 2026 17:15:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797009331;
	bh=NWtxNyXyoRhkOND5DWfhfbHPprg517Pybb/6aX3LYCw=;
	h=From:To:Cc:Subject:Date;
	b=cIv8IeK7hmmHGnEFe0sRlLwqJDU7RsvK7+VAlSQXqqzqh+yXWSNBCWeRXCjW6Hvix
	 05tBbDZrLvtLHMGUEuOxANOsFEwPSvkfPMvbKdcQCACK2DIZeEJ2VxU9mWbprUFoX+
	 U/J2LDnE2AQjfLOC1St4PPIDpM1GcPdvEhyXfior/BwPqK29TFLnx507FLEQZhZg3w
	 LSRth27kUDqRk27J4HijI/kENXjoC2huto6vXai+BOIbSkOMfWGeYncLJYVBuYjnYy
	 DaD0n1zu/CNNddqw5Nh/m4HSujA5XB60zXa1AnGGXLHYHs5MJx2l/oKCz8s1/KFzhG
	 iLBPcWhGZJNqQ==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org
Cc: linux-kernel@vger.kernel.org,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	"David S. Miller" <davem@davemloft.net>,
	=?UTF-8?q?Horia=20Geant=C4=83?= <horia.geanta@nxp.com>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ashish Kalra <ashish.kalra@amd.com>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Brijesh Singh <brijesh.singh@amd.com>,
	Bulent Abali <abali@us.ibm.com>,
	Changwei Zou <changwei.zou@canonical.com>,
	Dan Streetman <ddstreet@ieee.org>,
	Dhananjay Phadke <dphadke@linux.microsoft.com>,
	Evgeniy Polyakov <johnpol@2ka.mipt.ru>,
	Gary R Hook <gary.hook@amd.com>,
	Haren Myneni <haren@us.ibm.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Joel Stanley <joel@jms.id.au>,
	Johnny Huang <johnny_huang@aspeedtech.com>,
	Kim Phillips <kim.phillips@freescale.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-arm-msm@vger.kernel.org,
	linux-aspeed@lists.ozlabs.org,
	linux-crypto@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Neal Liu <neal_liu@aspeedtech.com>,
	Nicholas Piggin <npiggin@gmail.com>,
	Pankaj Gupta <pankaj.gupta@nxp.com>,
	Paul Louvel <paul.louvel@bootlin.com>,
	Robert Jennings <rcj@linux.vnet.ibm.com>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Sahil Malhotra <sahil.malhotra@nxp.com>,
	Seth Jennings <sjenning@linux.vnet.ibm.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Tan Siewert <tan.siewert@9elements.com>,
	Thara Gopinath <thara.gopinath@linaro.org>,
	Thomas Huth <thuth@redhat.com>,
	Tom Lendacky <thomas.lendacky@amd.com>,
	Tudor Ambarus <tudor-dan.ambarus@nxp.com>
Subject: [PATCH 00/12] crypto: Fix DMA mapping, bounds, and error-path issues (batch 2)
Date: Fri, 11 Dec 2026 17:14:07 +0000
Message-ID: <20261211171522.144882-1-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

These issues were reported by Sashiko.

This second crypto batch fixes twelve DMA-mapping, bounds-checking,
buffer-lifetime, and error-unwind bugs across crypto drivers.

Cc: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
Cc: "David S. Miller" <davem@davemloft.net>
Cc: "Horia Geantă" <horia.geanta@nxp.com>
Cc: "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>
Cc: Andrew Jeffery <andrew@codeconstruct.com.au>
Cc: Ashish Kalra <ashish.kalra@amd.com>
Cc: Bartosz Golaszewski <brgl@kernel.org>
Cc: Billy Tsai <billy_tsai@aspeedtech.com>
Cc: Brijesh Singh <brijesh.singh@amd.com>
Cc: Bulent Abali <abali@us.ibm.com>
Cc: Changwei Zou <changwei.zou@canonical.com>
Cc: Dan Streetman <ddstreet@ieee.org>
Cc: Dhananjay Phadke <dphadke@linux.microsoft.com>
Cc: Evgeniy Polyakov <johnpol@2ka.mipt.ru>
Cc: Gary R Hook <gary.hook@amd.com>
Cc: Haren Myneni <haren@us.ibm.com>
Cc: Herbert Xu <herbert@gondor.apana.org.au>
Cc: Joel Stanley <joel@jms.id.au>
Cc: Johnny Huang <johnny_huang@aspeedtech.com>
Cc: Kim Phillips <kim.phillips@freescale.com>
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-arm-msm@vger.kernel.org
Cc: linux-aspeed@lists.ozlabs.org
Cc: linux-crypto@vger.kernel.org
Cc: linuxppc-dev@lists.ozlabs.org
Cc: Madhavan Srinivasan <maddy@linux.ibm.com>
Cc: Michael Ellerman <mpe@ellerman.id.au>
Cc: Neal Liu <neal_liu@aspeedtech.com>
Cc: Nicholas Piggin <npiggin@gmail.com>
Cc: Pankaj Gupta <pankaj.gupta@nxp.com>
Cc: Paul Louvel <paul.louvel@bootlin.com>
Cc: Robert Jennings <rcj@linux.vnet.ibm.com>
Cc: Ryan Chen <ryan_chen@aspeedtech.com>
Cc: Sahil Malhotra <sahil.malhotra@nxp.com>
Cc: Seth Jennings <sjenning@linux.vnet.ibm.com>
Cc: Shrikanth Hegde <sshegde@linux.ibm.com>
Cc: Tan Siewert <tan.siewert@9elements.com>
Cc: Thara Gopinath <thara.gopinath@linaro.org>
Cc: Thomas Huth <thuth@redhat.com>
Cc: Tom Lendacky <thomas.lendacky@amd.com>
Cc: Tudor Ambarus <tudor-dan.ambarus@nxp.com>

Lee Jones (12):
  crypto: caam - Check sg_nents_for_len() errors in rsa_edesc_alloc()
  crypto: aspeed - Use software fallback when cryptlen exceeds DMA
    buffer size
  crypto: qce - Do not free unallocated dst_tbl on CCM decrypt error
    path
  crypto: nx - Account for hdrsize when sizing compress() bounce output
  crypto: nx - Avoid 32-bit unsigned overflow in decompress() input
    check
  crypto: ccp - Validate firmware-returned blob lengths before
    copy_to_user()
  crypto: talitos - Include eptr upper bits in
    unmap_single_talitos_ptr()
  crypto: talitos - Check dma_mapping_error() in talitos_edesc_alloc()
  crypto: talitos - Check dma_mapping_error() in AEAD setkey handlers
  crypto: talitos - Check dma_map_sg() return values in ipsec_esp()
  crypto: talitos - Check dma_map_sg() return values in
    common_nonsnoop()
  crypto: talitos - Sync SEC1 bounce buffer for CPU before reading

 drivers/crypto/aspeed/aspeed-hace-crypto.c |   3 +-
 drivers/crypto/caam/caampkc.c              |   5 +
 drivers/crypto/ccp/sev-dev.c               |  30 +++++-
 drivers/crypto/nx/nx-842.c                 |   5 +-
 drivers/crypto/qce/aead.c                  |   2 +-
 drivers/crypto/talitos.c                   | 101 ++++++++++++++++++---
 6 files changed, 124 insertions(+), 22 deletions(-)

-- 
2.56.1.987.g2ec0ab4260-goog


