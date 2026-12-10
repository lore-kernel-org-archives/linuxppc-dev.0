Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5A38606A31A
	for <linuxppc-dev@archiver.kernel.org>; Thu, 10 Dec 2026 13:56:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P1rAQaEz
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jlZ4r2D4Qz3bQq;
	Fri, 11 Dec 2026 00:56:44 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796911004;
	cv=none; b=BQVf43mk5sKlvtuQ/u6g++q5WyFMMOOZDyWTTsaXQ8zsVl/ksc0SlbHyhSRNH3ivVEJ+6XOX3GD55gpRrh7SqOKMzGpnzu9p+d0JW0k0m/ROxloqtc9619oEgt1N1yku+O0u4Erw+cN6GU+Evsj1qguvY0NUYRXtcmQ/lwWTNf/9HKVYw9Ocz71SoAzYZVDfnt7UcMxgAF3Z8En2T102O4WoTvfiPuH+QEPHQ9zr/z4OfoYfi5hg29OFsMV6jbrxiuI59SIA1uGSXZB/J1G+52BwfNq1j+P/g+XQhwmw1DSiFsc3UUmt02LFbN6vJaDKlRdrrVI3DB2kVV7QbbVWJA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796911004; c=relaxed/relaxed;
	bh=XfhGCKdLjT2CFgMe8NClzpAeL4KpeUzv5VYIYJWRGHU=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=X5tFCdWc5d466KNcnznRhxjsPonbwBXXT13mWPz0jE9uRkJ5ZqNFA0nYN+SVwJNZ4uTLtPIptoww26YBD0hDGF6ZcQ/10w29vumdhoitP8r+I+qUBBd5H965PSD9OsMWkWStSToJnCJXR1sjb1XhxsQ+BKsJWZuugsL+FuHs0kISDXBnfgCLuDkLJyj+YPuGeP7ClqDpdccOB6pYM5Pw3tgQnHV71y7z0zNFXLqRxtoeP3H8F8UMJy1dxuD6UEvtQCwxqnZNCUu/Z/DSIv9RycfMOLZtSFpHZuG4IeaY4YNaO9Bb3EPw3A513rFjACy2Edz6XG46vn9CvNY3h6IQfg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P1rAQaEz; dkim-atps=neutral; spf=pass (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=blum@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P1rAQaEz;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=blum@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [IPv6:2600:3c04:e001:324:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jlZ4q5FhDz30Vs
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 11 Dec 2026 00:56:43 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B59E262866;
	Thu, 10 Dec 2026 13:56:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C9F741F0092B;
	Thu, 10 Dec 2026 13:56:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796911001;
	bh=XfhGCKdLjT2CFgMe8NClzpAeL4KpeUzv5VYIYJWRGHU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=P1rAQaEz2rpTohPqUv43ScbgqKCgjKinZJj5EOLgJLdlnfNzNyTKY+UEXoh3swKom
	 nG2WGJ8YBINlbDQtUsNM/HFM6Ayt3V/Wfg8JjBT+UXa/1LuCY9dDBqaBSXlA9cPI7L
	 h2vf/55E4Qn88ek9v6d05sQRXbqHtnlEkxlWp1uspz200IbcHDrf/keRL1MzsRtqNM
	 X7WtCH6VbQsNMHmvAagHbLck2Zo1LmOc+W+jEAnKWPSqFWkrphma2urPzVQ8+K2hWQ
	 HMsWp/Sl1nJlVWncRvUuujEZdQ+zzw0qBgdIjDWlA+N0akmMlDM8Y65YQg+FSjWccX
	 pbQlE6erbyEKQ==
From: Thorsten Blum <blum@kernel.org>
To: Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Alexandre Bounine <alexandreb@tundra.com>,
	Zang Roy-r61911 <tie-fei.zang@freescale.com>,
	Paul Mackerras <paulus@ozlabs.org>
Cc: Thorsten Blum <blum@kernel.org>,
	linuxppc-dev@lists.ozlabs.org
Subject: [PATCH 08/11] powerpc/sysdev/tsi108: Ignore truncated PCI bus-range
Date: Thu, 10 Dec 2026 14:55:14 +0100
Message-ID: <20261210135505.4738-21-blum@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=991; i=blum@kernel.org; h=from:subject; bh=QESO5O0Y7VlTj2sv07Xctg4Q/0bu7Hx+nD0BTp2tQ/k=; b=owGbwMvMwCUWt7pQ4caZUj3G02pJDNlS6z1vcpj6as5xrqk96TDvgs6ZsL6zJyR/zjbbOn3Zd t9pV1RmdpSyMIhxMciKKbI8mPVjhm9pTeUmk4idMHNYmUCGMHBxCsBEBJ8y/JX/kM8tm85UG9G2 4cMvCSGzxbv/pp6+UvMhOfamg7m7HScjw8bJp55N7DxqzX371Z7vOU/Tdq0QuFt9LnIJ4/WrJrI zs7gA
X-Developer-Key: i=blum@kernel.org; a=openpgp; fpr=1D60735E8AEF3BE473B69D84733678FD8DFEEAD4
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

tsi108_setup_pci() reads both bus-range cells even after warning that
the property is too short. A truncated property can cause an
out-of-bounds read.

Clear bus_range if the length check fails so the host bridge uses the
default bus range.

Fixes: 2b9d7467a6db ("[POWERPC] Add tsi108 pci and platform device data register function")
Signed-off-by: Thorsten Blum <blum@kernel.org>
---
 arch/powerpc/sysdev/tsi108_pci.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/powerpc/sysdev/tsi108_pci.c b/arch/powerpc/sysdev/tsi108_pci.c
index 07d0f6a83879..dd685d385bfa 100644
--- a/arch/powerpc/sysdev/tsi108_pci.c
+++ b/arch/powerpc/sysdev/tsi108_pci.c
@@ -203,6 +203,7 @@ int __init tsi108_setup_pci(struct device_node *dev, u32 cfg_phys, int primary)
 	if (bus_range == NULL || len < 2 * sizeof(int)) {
 		printk(KERN_WARNING "Can't get bus-range for %pOF, assume"
 		       " bus 0\n", dev);
+		bus_range = NULL;
 	}
 
 	hose = pcibios_alloc_controller(dev);

