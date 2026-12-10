Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C247606A31A
	for <linuxppc-dev@archiver.kernel.org>; Thu, 10 Dec 2026 13:56:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OtvDGbF0
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jlZ441G2Rz30Vn;
	Fri, 11 Dec 2026 00:56:04 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796910964;
	cv=none; b=DHDh7EGxaxE6hbQoI8qEX17ROmpvZtR6lEerLag2tYo5NOC8XzsKrnZ4CN02pPdLkR9SQp6VD+5wa8JW8Nyn1mnS9Nk157Cppp6/ItcYQztD/zaKCs37Cvn4PsRHdQjebhXfyzYpo6AA+EnNnTmEfrzYIIli5hVo9A6YKgBhIOrIZPwRytu1L/ai6V/p9A7hb6Cc10G6cIrjDL/QUxB9XBDXyWKC064vRkUfu3G7J8qZ+ID0YINlLlOXOe3EZKd63mOQdgwi1/VNxw7HXeAodUHBTs/SzZoAV3RWVdxtzOFzWCWAOj+oGIVpn/dyyHFxU5L1NmnvPrEQuMhgMvuGwg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796910964; c=relaxed/relaxed;
	bh=lf0+c6ZX1z8It9xZu9p/zcZTtv5xMtdyDAQOTeewHT0=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=QXWJgXFfaBEt3YWGzqB3qqQWTPA5RrNvAAK+PSrBL8ztVA5khWCyuWRzsgM+zmnZOX2WWyRbJbELNBOwY2IUcm34hX3CUQDg8wOxet2CYJb5eYxstGsAArAq71x/WOjbsck0PXynbkR6lbntvfOycod2RzhdFte/qEr47ewCAzYFjobcIcnxvuzrWtCsomDEeQQiyFJjVT+ZLMr39/Yv3/bmoIRftxwSuatnqfmp77MOpqqAE82sqtDiFMe09pAHDYU0IDwO4U0cLOq3iHH5mSmCs6GQY/6wJ06oGy8I2EzIrthWRyb3/Xh0XD0AGVtCnEtSFdECY2bKiG0ZgXdmsw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OtvDGbF0; dkim-atps=neutral; spf=pass (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=blum@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OtvDGbF0;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=blum@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jlZ430vvzz30Vf
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 11 Dec 2026 00:56:03 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 231B845955;
	Thu, 10 Dec 2026 13:56:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8A22E1F00A07;
	Thu, 10 Dec 2026 13:55:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796910961;
	bh=lf0+c6ZX1z8It9xZu9p/zcZTtv5xMtdyDAQOTeewHT0=;
	h=From:To:Cc:Subject:Date;
	b=OtvDGbF0DskvKY5pce9grP51EJyt42O5qlvw+oXa9NFGlrWW7GiYsZjwax4aIhcsT
	 z6Swg6UTCCXUdJicdpOWZjU4f+RTQoDoQSD35DQOCJujL00pzjvRdaB/HNpn3LjrL6
	 5AzoyU9yJj24A9Z7nLlRSX5Z7jomdVoQadeqRRqNMKH65OnMM1I5snSH0aRLVpiruO
	 WisoZ1y7ZL0vQcbLRJxpPMZO++TB8pLi5OHimq6hgG3/625IDq7SrBBxM09HelJjbB
	 LG1/m0lR1/y57cfOS5dOpmu9COObGS79FgfZqS+Ka0fFyiE+KEFigjfHA5w9o5AiEK
	 LSlhAsuEcp/Eg==
From: Thorsten Blum <blum@kernel.org>
To: Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>
Cc: Thorsten Blum <blum@kernel.org>,
	Benjamin Herrenschmidt <benh@kernel.crashing.org>,
	Gerhard Pircher <gerhard_pircher@gmx.net>,
	Kumar Gala <galak@kernel.crashing.org>,
	Guennadi Liakhovetski <g.liakhovetski@gmx.de>,
	Paul Mackerras <paulus@ozlabs.org>,
	Scott Wood <scottwood@freescale.com>,
	Stephen Chivers <schivers@mandarin.aust.csc.com>,
	Andy Wilcox <andy@protium.com>,
	Jon Loeliger <jdl@jdl.com>,
	Wei Zhang <Wei.Zhang@freescale.com>,
	Haiying Wang <Haiying.Wang@freescale.com>,
	Xianghua Xiao <x.xiao@freescale.com>,
	Alexandre Bounine <alexandreb@tundra.com>,
	Zang Roy-r61911 <tie-fei.zang@freescale.com>,
	Josh Boyer <jwboyer@linux.vnet.ibm.com>,
	Stefan Roese <sr@denx.de>,
	linuxppc-dev@lists.ozlabs.org
Subject: [PATCH 00/11] powerpc: Ignore truncated PCI bus-range properties
Date: Thu, 10 Dec 2026 14:55:06 +0100
Message-ID: <20261210135505.4738-13-blum@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1383; i=blum@kernel.org; h=from:subject; bh=AZyMtS2Z2GPyD+oMB3zRP0h5hUqrr5gvw80fBBt9Hgw=; b=owGbwMvMwCUWt7pQ4caZUj3G02pJDNlS6y1L9om4Hvpw7fbTxWeSPNSK1oTeue+UH7NszV82Y 8dHx05ldZSyMIhxMciKKbI8mPVjhm9pTeUmk4idMHNYmUCGMHBxCsBE1toy/JX+G2h3fMaFGYo/ v9hvvnnZKsP5btq9458/rajzCJ7m4OHE8D/NPOeea3QKy2erd99kE57ICcRF3ZJPyjdqOGUSmnY gnh8A
X-Developer-Key: i=blum@kernel.org; a=openpgp; fpr=1D60735E8AEF3BE473B69D84733678FD8DFEEAD4
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Several PCI host bridge drivers can read past the end of a truncated
bus-range property. Use the default bus range if the property is missing
or truncated.

Compile-tested only.

Thorsten Blum (11):
  powerpc/amigaone: Ignore truncated PCI bus-range
  powerpc/embedded6xx/linkstation: Ignore truncated PCI bus-range
  powerpc/embedded6xx/mvme5100: Ignore truncated PCI bus-range
  powerpc/embedded6xx/storcenter: Ignore truncated PCI bus-range
  powerpc/fsl_pci: Ignore truncated PCI bus-range in fsl_add_bridge()
  powerpc/fsl_pci: Ignore truncated PCI bus-range in mpc83xx_add_bridge()
  powerpc/powermac: Ignore truncated PCI bus-range
  powerpc/sysdev/tsi108: Ignore truncated PCI bus-range
  powerpc/44x: Ignore truncated PCI bus-range
  powerpc/44x: Ignore truncated PCI-X bus-range
  powerpc/44x: Ignore truncated PCIe bus-range

 arch/powerpc/platforms/44x/pci.c              | 21 ++++++++++++++++---
 arch/powerpc/platforms/amigaone/setup.c       |  4 +++-
 .../platforms/embedded6xx/linkstation.c       |  4 +++-
 arch/powerpc/platforms/embedded6xx/mvme5100.c |  4 ++++
 .../platforms/embedded6xx/storcenter.c        |  5 +++++
 arch/powerpc/platforms/powermac/pci.c         |  1 +
 arch/powerpc/sysdev/fsl_pci.c                 |  5 ++++-
 arch/powerpc/sysdev/tsi108_pci.c              |  1 +
 8 files changed, 39 insertions(+), 6 deletions(-)

