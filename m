Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87DD3606A32F
	for <linuxppc-dev@archiver.kernel.org>; Thu, 10 Dec 2026 13:56:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=laeWb5tj
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jlZ4926jCz30hr;
	Fri, 11 Dec 2026 00:56:09 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796910969;
	cv=none; b=gBEg+mTWu+VhM+jFftykHNXhXvwndsHK5M9I9quWWxwQ1DRpfzHBlkvjVQYiJN9zFUxsfDgKOSRci46eXivK5ytNm2zNJAgaVJn5BZNU9gJTd8JOxCWVG3gEC9jEcU2AU/0Y1EUIgdH/gVhL7IrEQyaBiyzSe8SlHog8tQtsUIgqk7aOcx9ejDdJecphnCMy0zFTLx2XPhpcIh6QCL96XxFLFKaHcRY3j5mEx8yVNFGMTdpOPz1cyOqShsvqEm4sIM6uoGibfK76ACGr/A6MLnpUHBDkpdQnpGW/uflwlTHoYMtcrgTYfkzeIm/WZJ12q7pAmtn8kHucss2x3ghgdQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796910969; c=relaxed/relaxed;
	bh=J3C+KOZtNwi+/bOHIkIUJgX22hPU2GZVfx6dTbTWUXE=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=G18yXCA9MUMi2uvpiaVWgOaL37PaXJHyqm+vI1wBss21Zc3+pgLCfFJ81FmWRKf9yn1OAH0qmENwzQXoGFxixxDFCJi6/2PgUZOGHhbp2085CJXw3yzm15DXH7U4BwbO2URnDKY6WWuTN0wrtQABy4pPZOQtzUnLZLvrIlQfjBFnC1tFFlc/f3bbt29F6ypVzNVsjUAOaCDA/auE6jnZxp6H48zCwikN+U0Cs07gwoTWXcQpmLbVJ1vz+wJumcjNzNyB1A7/vLIDz6L5h4z8y2ko/3n8dpVM5BoaWAFP4F5KfF3yISJdR5Ni1bs3IlbbRXUwMa2KNShgjLTDjdPQIQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=laeWb5tj; dkim-atps=neutral; spf=pass (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=blum@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=laeWb5tj;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=blum@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [IPv6:2600:3c04:e001:324:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jlZ4850ksz30Vf
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 11 Dec 2026 00:56:08 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E6FEF628D2;
	Thu, 10 Dec 2026 13:56:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2309A1F00A04;
	Thu, 10 Dec 2026 13:56:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796910965;
	bh=J3C+KOZtNwi+/bOHIkIUJgX22hPU2GZVfx6dTbTWUXE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=laeWb5tjtRVicy5W769NkCzHGbkGUbY3hF+O/IxIhFlhWcnbJPiW/KSBpZN0jHoDD
	 wOoZe+16PihRK1/EdP4Wd47SdcWnZFHOMqyfH9xBbgwh2KhgkS5BCA+DaQaUuQcHNf
	 cT0yDpYSnlVOObh6t20lRfmRUJvC70iy4eZs9GoK0ELZQU9lX4exwow3RQzX9tN1a9
	 2xopdQZ3BynfQyD0x3ExWiZfYEVzjE5lbY79rn7bTp1h1S5nuQ8W4qihXtSFdCSEfJ
	 +9Ed8w79jAMCv5cS1d3UQ9qCNOSmQnjPK1L/1FdHt3tBSShxJbyW+DnlGaeMCgbOm7
	 +v09gN7NRIIhw==
From: Thorsten Blum <blum@kernel.org>
To: Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Benjamin Herrenschmidt <benh@kernel.crashing.org>,
	Gerhard Pircher <gerhard_pircher@gmx.net>
Cc: Thorsten Blum <blum@kernel.org>,
	linuxppc-dev@lists.ozlabs.org
Subject: [PATCH 01/11] powerpc/amigaone: Ignore truncated PCI bus-range
Date: Thu, 10 Dec 2026 14:55:07 +0100
Message-ID: <20261210135505.4738-14-blum@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1169; i=blum@kernel.org; h=from:subject; bh=XzC6o7OZxDrGoGrWAd3hOTpKqR0FKpTY3H6UTqhZnxA=; b=owGbwMvMwCUWt7pQ4caZUj3G02pJDNlS660jOybL2Tt1CGnptHXLP5HbozrpwIJ7D6bcDoi/I T/v//7yjlIWBjEuBlkxRZYHs37M8C2tqdxkErETZg4rE8gQBi5OAZiIUSwjw8/izec5AstXtR9J ixB5dqY2arVC5NLLz2Qn7+GTSlZf68zIcNZiB+PuVO+5Nou3c9vKTT5nzDr56cS1V3Kne/y+t+Y WFycA
X-Developer-Key: i=blum@kernel.org; a=openpgp; fpr=1D60735E8AEF3BE473B69D84733678FD8DFEEAD4
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

amigaone_add_bridge() reads both bus-range cells even after warning that
the property is too short. A truncated property can cause an
out-of-bounds read.

Clear bus_range if the length check fails so the host bridge uses the
default bus range.

Fixes: 54b318aa5211 ("powerpc/amigaone: Add platform support for AmigaOne")
Signed-off-by: Thorsten Blum <blum@kernel.org>
---
 arch/powerpc/platforms/amigaone/setup.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/arch/powerpc/platforms/amigaone/setup.c b/arch/powerpc/platforms/amigaone/setup.c
index 33f852a7625f..0803c165dc0c 100644
--- a/arch/powerpc/platforms/amigaone/setup.c
+++ b/arch/powerpc/platforms/amigaone/setup.c
@@ -45,9 +45,11 @@ static int __init amigaone_add_bridge(struct device_node *dev)
 		return -ENODEV;
 
 	bus_range = of_get_property(dev, "bus-range", &len);
-	if ((bus_range == NULL) || (len < 2 * sizeof(int)))
+	if (!bus_range || len < 2 * sizeof(*bus_range)) {
 		printk(KERN_WARNING "Can't get bus-range for %pOF, assume"
 		       " bus 0\n", dev);
+		bus_range = NULL;
+	}
 
 	hose = pcibios_alloc_controller(dev);
 	if (hose == NULL)

