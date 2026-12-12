Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21676606A31A
	for <linuxppc-dev@archiver.kernel.org>; Sat, 12 Dec 2026 10:05:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kEYMP763
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jmhrJ66hLz3c47;
	Sat, 12 Dec 2026 21:04:48 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797069888;
	cv=none; b=NzHZ5UwskY9OVUZiBC4ZtpKiKFfEGejBfePlELYKbBvtdlIlNslGg/4YrnMOy1ElgKHHhUG1VgBcnRxh4KVjE8sdpu3QoDLEGooA1OLhxZtN0GrVFQ2sv9a6zjpDhOK7TIjOxD0XscR424zDDVyLgBRkC7+4UTctKdX9L4RDVMN9BwNVHqe7b9EJBd0sf7oDsyX8UCVleOWyPhQdynBbACLDsMBpz7Sn7B6ZW4uFPcIRM4T2i2fhzk6tzHQK0zeSogrF0jpmnfVCp/nEfjQzqfCWMI61KBOkDa6MCh2PtrverAhfOACLETvTRMnlLxhMQqH8euPsKhWncvSKaGJH3w==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797069888; c=relaxed/relaxed;
	bh=5fe4ReiXEHIgHJLu7CItCgq3ZkpFxzyagSgMdX1Q4PQ=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=TjaYRr8kLegaZ6nfCeSM1gq/t6A0JeoPGLTz8X2MLfj8hTIFsioN0+vc20CSjthSEQ7GADG6omJFL0CkLiIrRUc/hWdFR4kCx1+cgtWGdNB0QI8MNHz8I26ttcLKMGx+6w3CHNHV/9Wcv81MI+4LLvYlat2vqY5HIlRECfhaczOYLJhBao0mIWMdKaRN3AMubmH4nmicT6g7XADWroLhMxiZSazDBmSa2tuzDWf5UXAWwqzg7zp3AvAe+RbN0VLTn2o7x87nKQxIQeI5gd1VZAB8eyFboVacy0Aal/4R6KHDdtjHpRmkCknAovcL70Qt5uf03LYiysQ0Dk82F/9dyA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kEYMP763; dkim-atps=neutral; spf=pass (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=chleroy@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kEYMP763;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=chleroy@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jmhrJ1s23z3c3g
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 12 Dec 2026 21:04:48 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6DFCA43C1B;
	Sat, 12 Dec 2026 10:04:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 81DDB1F00936;
	Sat, 12 Dec 2026 10:04:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797069886;
	bh=5fe4ReiXEHIgHJLu7CItCgq3ZkpFxzyagSgMdX1Q4PQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kEYMP763tE+k49F0K+FClTspDWHT43ZlQkZMC3NohCxVGOt+7iieatm+Kag1eiRSn
	 lquH+TzNAJDX+dm7ym27aX7JIBK0EwubMjEcJD/CCk69r3e6bJ1ZsiITO4vEVwJsh0
	 wiFN3QV1wFvZYZomYmfLmkWfCy1pdokn2U/DqKg2+8VCCa54IKmJzbfURDaeWt/I3P
	 DBWgkhl0gd8L7AQD40u16mw6tKS+D8wCE6u5XqOEx4netrvNHP3eufsMaTC+6fvDbY
	 CY92wZdldVFuJb1P6/rTpp0p0PKRoZIGQD4O+WD8hvnddKGEuCAOHkj69Ur0mvkG2P
	 sJS+cRCu7hftQ==
From: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
To: Zhu Jun <zhujun2@cmss.chinamobile.com>
Cc: Christophe Leroy <chleroy@kernel.org>,
	linuxppc-dev@lists.ozlabs.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] soc: fsl: qbman: Release the private memory node reference
Date: Sat, 12 Dec 2026 11:04:11 +0100
Message-ID: <179706983798.3104288.14927082219085622741.b4-ty@kernel.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261112023119.118215-1-zhujun2@cmss.chinamobile.com>
References: <20261112023119.118215-1-zhujun2@cmss.chinamobile.com>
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
Content-Type: text/plain; charset="utf-8"
X-Developer-Signature: v=1; a=openpgp-sha256; l=656; i=chleroy@kernel.org; h=from:subject:message-id; bh=7+Iyj+K3yeAMHskoaumj6wQh74BTeP6e2ZKL7soo7u0=; b=owGbwMvMwCV2d0KB2p7V54MZT6slMWTLymjYZJ3pf/OQmVX6jPrh+3dOl8/ykuGZZ/5DzUWnY lvIsh3mHaUsDGJcDLJiiizH/3PvmtH1JTV/6i59mDmsTCBDGLg4BWAica8Y/krKdS7a8kG3hG/e h6k68rNNnif6byvdFSh/dPHaG3svOsox/LM/brnbrsvkkqDUDlX3YxLPLn3cf5Nr/Zypv6TXK9d uimcEAA==
X-Developer-Key: i=chleroy@kernel.org; a=openpgp; fpr=10FFE6F8B390DE17ACC2632368A92FEB01B8DD78
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-9.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Thu, 12 Nov 2026 10:31:19 +0800, Zhu Jun wrote:
> qbman_init_private_mem() obtains a node reference through
> of_parse_phandle() or of_find_compatible_node(), but never releases it.
> The reference leaks on successful initialization and on errors after the
> lookup.
> 
> Use automatic cleanup to release the reference on every return path once
> the reserved memory lookup and any reg property update are complete.
> 
> [...]

Applied, thanks!

[1/1] soc: fsl: qbman: Release the private memory node reference
      commit: a8404977c6f938435e88f6d3e17a21c1b4c05413

Best regards,
-- 
Christophe Leroy (CS GROUP) <chleroy@kernel.org>

