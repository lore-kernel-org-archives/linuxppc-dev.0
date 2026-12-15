Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB4B6606A322
	for <linuxppc-dev@archiver.kernel.org>; Tue, 15 Dec 2026 13:21:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dT9zTpuN
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jpd3R1P1zz3c01;
	Wed, 16 Dec 2026 00:21:07 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797340867;
	cv=none; b=fkqVT+rWwpjYZPIG3/SlKbr1RXdzwG64d1U1gq1QZvTaQJ2mS1K4g/kzJCE51biMu93jL5T5K5UoPSGZOFIEI7cgYaPBfHHPUJgEs7WGiPk+AHLKFN0+2Nz19UGNHYyT3n+oAdrdARnJDLlK0M77RgT1LBjO9xM6wmpUwI8BwCk474H8a30yLfytpS4fyz6owQYIuPrphbOrZqnn86ymHLpqGeFzUzqcsJlNDPUDv4iXxfgIPpx5QBffFWcnrMKhjVw6f95O6numldNY7ciUR3xQrqp8iUa05dJfDwqp9zZvFqgdY/XlXfmkFxmU6S/eyqyGSHsDDwXIlhhH+40IXQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797340867; c=relaxed/relaxed;
	bh=fgfaz3z3TllEskuhctr4b65bIs99GTEVAOy0QEmuCUI=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=MjI6DlTodw4fU47i3UAfGjZ2MME19f6iMkiZsoYUfOuFqGGdxUMK1QPhkWPPmVcUaNz/HfP5mjGhxi6XAsFzcRRgrLzt2I38AWCHmo+fh/GI/sJ43luQr/5DexQMC7r23oyzkRkbpGl39998p5SVN6pLjG9BTNXW/ivJzI+Fdl2+Y61eBRWfnyAvxu6slobC+NYHcnKotWCh2tqPEQCZU6osv7qgH/1GseVXSFcxmL8da1ExcuNbwYWnBvsUlOHSpyM7+/quISVF2zOBRQhzRGNWbet3vneH8tqqQ5KrqkFvMWFcUvhghcpGvH7yGsZoQuPknLooFelx79MR8CWK1A==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dT9zTpuN; dkim-atps=neutral; spf=pass (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=blum@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dT9zTpuN;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=blum@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jpd3Q3FwZz2yDc
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 16 Dec 2026 00:21:06 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E360440DAC;
	Tue, 15 Dec 2026 13:21:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C46091F01574;
	Tue, 15 Dec 2026 13:21:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797340863;
	bh=fgfaz3z3TllEskuhctr4b65bIs99GTEVAOy0QEmuCUI=;
	h=From:To:Cc:Subject:Date;
	b=dT9zTpuN+MaxKbcmJ+Q8u3s2IZsRPcvnr5zUjzRFXcpgPp9mCw3jkDO8JwrtsLOWl
	 /5j+9CpbppawG2tsVCcNR2joHXDin1CVIY1RtldzFFVwNgcHAH1AlmGoa3KTAxxrbG
	 oNvUbp875JTbXU6z3cx7mvK2sWbdvcZZySsLZ2u0a4BhGY2F7OiBS9YfgeWG7rqUXk
	 83XNC4sQQfUfrAS7skz2EunphyC16lwqAcBXOcT0E7m8a46wzyF1QGPR7yaDB+ywaE
	 wEoPI0oOS2nQeg9TajBxRzRnkRvBeIFszjHrDkeYgnt9kQkHA8wFfQfgpsrBEYDaFT
	 9oikZuf3kINKQ==
From: Thorsten Blum <blum@kernel.org>
To: Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Thorsten Blum <blum@kernel.org>,
	Paul Mackerras <paulus@ozlabs.org>,
	Benjamin Herrenschmidt <benh@kernel.crashing.org>
Cc: linuxppc-dev@lists.ozlabs.org
Subject: [PATCH] macintosh/smu: Fix hex dump length for command buffer
Date: Tue, 15 Dec 2026 14:20:43 +0100
Message-ID: <20261215132045.90203-2-blum@kernel.org>
X-Mailer: git-send-email 2.56.1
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1199; i=blum@kernel.org; h=from:subject; bh=T+fFkOTm3MPjCtPvTDNsN3P8V0d0RE/DfwoTI961d0Q=; b=owGbwMvMwCUWt7pQ4caZUj3G02pJDNmKdmv/L3ZqOrVbf8rR7ZMzKyZEfvWQmljwMFDuxeX5n vGub1p9O0pZGMS4GGTFFFkezPoxw7e0pnKTScROmDmsTCBDGLg4BWAihYWMDLeXfs+NrtnJF9k4 VzmwPNKld1uH5e1TX+U+r568dMFkwZeMDFu2HvH4/ucH/1WxvQvPmHj1a2jujo9qZoyNtpu4eu9 SZU4A
X-Developer-Key: i=blum@kernel.org; a=openpgp; fpr=1D60735E8AEF3BE473B69D84733678FD8DFEEAD4
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The debug output in smu_start_cmd() uses a hard-coded width of 8 bytes
regardless of the payload length, which can include uninitialized bytes
for shorter payloads and truncate longer ones.

For example, smu_set_fan() initializes only 4 bytes for the newer fan
command, so the hex dump could include 4 uninitialized stack bytes. And
the legacy fan command has a 14-byte payload, but only its first 8 bytes
are dumped.

Use %*ph and cmd->data_len to match each payload's actual length.

Fixes: 183d020258df ("[PATCH] ppc64: SMU partition recovery")
Signed-off-by: Thorsten Blum <blum@kernel.org>
---
 drivers/macintosh/smu.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/macintosh/smu.c b/drivers/macintosh/smu.c
index 05829af74be1..dda1731a3147 100644
--- a/drivers/macintosh/smu.c
+++ b/drivers/macintosh/smu.c
@@ -124,7 +124,7 @@ static void smu_start_cmd(void)
 
 	DPRINTK("SMU: starting cmd %x, %d bytes data\n", cmd->cmd,
 		cmd->data_len);
-	DPRINTK("SMU: data buffer: %8ph\n", cmd->data_buf);
+	DPRINTK("SMU: data buffer: %*ph\n", cmd->data_len, cmd->data_buf);
 
 	/* Fill the SMU command buffer */
 	smu->cmd_buf->cmd = cmd->cmd;

