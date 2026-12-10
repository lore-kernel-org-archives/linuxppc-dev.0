Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6828606A31A
	for <linuxppc-dev@archiver.kernel.org>; Thu, 10 Dec 2026 13:56:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iInpjpXr
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jlZ4Q09MHz30Vy;
	Fri, 11 Dec 2026 00:56:22 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796910981;
	cv=none; b=MguIZYw62A6PTFC48xFbajZNVkOSWX0/8tYH1KUHbczWHvJVZhq/1YrVu8Vq26miMCcR1kNHq8qF/w24sT4nl0iXguHPMLZRcbGHJSK7NA8jzhdRcHwQD01hMqsENEMYwmIwufrRQp7H1ixR1YZNaPBXOdJslt0jIEB3rPct2B3P8CuECziISuTwJcc9J3Un4iUntilc7GVXTZtDZUYxJf1rD5Qk1eb/tBhevgl86v6XAHkOqQWQQe2gJ4mMBMNkh5PMVLc69afa1W9OxvxcnlC3BhS5RDmNuaHTjf/LIAE7OLTaWxUz1w1eOpTA5fUGa0rCdJkbWokPmYIijOPmDQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796910981; c=relaxed/relaxed;
	bh=e659VxQzlIoksDByXFVXrvL8oqAwYWdz2MXUUWEkV/Y=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=SWszY28nz3/fZiRcZ3JCBXqWdXc3xvlBV7o0SItEp0qb18q/RcqJDEasf2I0CB15hOEmGgv0nVBPvUeE/UhpcQLCGyFBW4ozSVSw5SBhrEADeQzejOJFkhUyVnlOEuucHhN/+rfql1b0f8fdGOOlJHhIkBcipxDn3IxaqvPmuO8vYoezTpM8/Q0v+qMRSssBSa2v8GTY5VS5/jnu4Tfc238Ws2NvrX/QeNUPX5RjhzyI5lLxyR2pf4OGxswng+5tpuIOWhl7wFjfTpyFctW6JSolDHjTBmHmca0q5DNVP8CSfNVAm+xqX46Ktd3Bpixg3+tkfY1fVx1KVJVoD5yINA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iInpjpXr; dkim-atps=neutral; spf=pass (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=blum@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iInpjpXr;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=blum@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jlZ4P2WzBz30Vf
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 11 Dec 2026 00:56:21 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D26E445966;
	Thu, 10 Dec 2026 13:56:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 164DF1F00A04;
	Thu, 10 Dec 2026 13:56:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796910979;
	bh=e659VxQzlIoksDByXFVXrvL8oqAwYWdz2MXUUWEkV/Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=iInpjpXruw49JQldiApG7TxFDWTpmWY54CqaR+ujwNcF0Kf2ekk9GF97N+fVeRiW7
	 R+1czhCevSTvX5yhx+sVqY4fQDl0iPSMO7cajq14K0llro3FBF8pQgU4zNqFs/aolb
	 iwkAWr+tSmgeMCvvN18xie3YpiRoApxvoMejAotRbaqseMU0wzPgIhUu5hCOL8l/VA
	 xOcNnIWtlnSy4KfBTn+nVNWchqf+sxvyNGhHKvu6YBuG0w/+9XaYvVx02CdVLLJM3n
	 lAeU+lk2MNWLopqaWKjbTBEZydkn0u4b3+qrWwofpHzZP6qVNET6MIIqeJBvBADliY
	 zUzhz9tZDIl+g==
From: Thorsten Blum <blum@kernel.org>
To: Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Kumar Gala <galak@kernel.crashing.org>,
	Jon Loeliger <jdl@jdl.com>,
	Andy Wilcox <andy@protium.com>
Cc: Thorsten Blum <blum@kernel.org>,
	linuxppc-dev@lists.ozlabs.org
Subject: [PATCH 04/11] powerpc/embedded6xx/storcenter: Ignore truncated PCI bus-range
Date: Thu, 10 Dec 2026 14:55:10 +0100
Message-ID: <20261210135505.4738-17-blum@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210135505.4738-13-blum@kernel.org>
References: <20261210135505.4738-13-blum@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1169; i=blum@kernel.org; h=from:subject; bh=XTJ8kFtsbNpxMwhQHNi45rMZOqWo0GZrRN7g6m62BtY=; b=owGbwMvMwCUWt7pQ4caZUj3G02pJDNlS6x2OXcgtK5n3KeBqkeKbgH17N72tkeyouK787vmHm GeRG5PlO0pZGMS4GGTFFFkezPoxw7e0pnKTScROmDmsTCBDGLg4BWAih9gYGb6eLT5t7NuSyeE9 6Zm9yl3vnj+rF8y3/Ln4t8jhnGdXv11lZDhy5kLEs80lbg67P3f+Ye1tdLv1kkterMdrjpsXS94 HK04A
X-Developer-Key: i=blum@kernel.org; a=openpgp; fpr=1D60735E8AEF3BE473B69D84733678FD8DFEEAD4
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

storcenter_add_bridge() reads both bus-range cells without checking the
property length. A truncated property can cause an out-of-bounds read.

Check the length before reading the cells. Warn and use the default bus
range if the property is truncated.

Fixes: 3490cba56f7f ("[POWERPC] Add initial iomega StorCenter board port.")
Signed-off-by: Thorsten Blum <blum@kernel.org>
---
 arch/powerpc/platforms/embedded6xx/storcenter.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/arch/powerpc/platforms/embedded6xx/storcenter.c b/arch/powerpc/platforms/embedded6xx/storcenter.c
index e49880e8dab8..c0856173577b 100644
--- a/arch/powerpc/platforms/embedded6xx/storcenter.c
+++ b/arch/powerpc/platforms/embedded6xx/storcenter.c
@@ -50,6 +50,11 @@ static int __init storcenter_add_bridge(struct device_node *dev)
 		return -ENOMEM;
 
 	bus_range = of_get_property(dev, "bus-range", &len);
+	if (bus_range && len < 2 * sizeof(*bus_range)) {
+		pr_warn("%pOF: truncated bus-range, using default\n", dev);
+		bus_range = NULL;
+	}
+
 	hose->first_busno = bus_range ? bus_range[0] : 0;
 	hose->last_busno = bus_range ? bus_range[1] : 0xff;
 

