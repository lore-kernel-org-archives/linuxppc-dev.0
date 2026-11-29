Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F847606A31C
	for <linuxppc-dev@archiver.kernel.org>; Sun, 29 Nov 2026 12:51:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g2G4HvkJ
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jcn8F2ZJMz2xLt;
	Sun, 29 Nov 2026 23:51:09 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1795956669;
	cv=none; b=Cvqi36FL2CEnzaaYwXM2z1D2viFzsqVBdFqfNFQ/M49I97ZwyiSY3Zjn2Yy1QptL2i+CBlz1SXH0KaATV5+TcgC8QlGTw4BJFWoi5Pm+NdijA9pViB/0uJ1SsBlyeC0OPzkGmfPyg3fOGAQ4s5gL1TN3Hgzu+G1158jdkoEjnKCu/DIQeCK2Mf0Z7M1EW3dvSB+y/d4DxomXSgHqqviIZhoYhanvEMDTKwqKtUn2BgTF90hzBHqyVITkpk2leTsTkwajwJ90XBktwbiz4gfrhwqD7/nq/4Kugp9+9aW6kvlyih25Ml0UxjyC4zazdYVh8Lv5Vyho/eNv+oq6jgoLUg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1795956669; c=relaxed/relaxed;
	bh=E6T+WS3IPl8+ncojfYGYOclsvJu4Z2+qDjdciPbCeH4=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=jK8Uw6On/ArP1ntYcwLUaaFEA595CGF0b8ZHqI3I3wTAnxb5yORGnex1dWt0xPv87vIaF6wcpz/XWcyx9LZuFbeWy/J+EFEjRyjxqr5RIv2sXBCqF0YkkjLzQViKBdl5umvcmQU5OW654Xm2AcjmbYbUaFEPFBUwLQ4RgpFsBXsc2fFMjgm6xdA/vgCRyTUD7ljvxlITKiIIiRAF4mH8yTMAhcg4MVo/fq7pGtSzuOjm6sRcTgNajgKlDGarMxOUukDhWcbfcZQ4olP6dCpvFc8vcOkFYh5eLPKcpULvaUTBFokm63RrUAgoT2PLwX4bk+gxYCdNiNQQLKAC7cwudw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g2G4HvkJ; dkim-atps=neutral; spf=pass (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=blum@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g2G4HvkJ;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=blum@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jcn8D378Wz2xLq
	for <linuxppc-dev@lists.ozlabs.org>; Sun, 29 Nov 2026 23:51:08 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id EA818408A1;
	Sun, 29 Nov 2026 12:51:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6BE2B1F00896;
	Sun, 29 Nov 2026 12:51:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795956665;
	bh=E6T+WS3IPl8+ncojfYGYOclsvJu4Z2+qDjdciPbCeH4=;
	h=From:To:Cc:Subject:Date;
	b=g2G4HvkJyaNQ+v7r4OpEKvhg+29EYn6FHlCBZ7btqW4KcxXuC2xTaRI0YQXSLJZHk
	 HEKb95K0jZtMFy2/cJt/NHehxI7SzK+lmozITa4Z3QTfrbJSehCglCHo+vgHcBGLWL
	 nOFtKskFtRNmLgaNlDrzdv07FXMkPVmcITs0ZBKdii7JkRalhp6XFxKGigyGDw8jUD
	 dZ/xIBwlMXaSbMZu8mzySF4tM9WsnraDJ+El743yJzTZG6CLVe69j0TBtKQcExYvx6
	 Ta0RvgRWyMWEnMlnP/3dOx4YEzsf4d/tPcXK+jstUThslA77n8InhBPrAVKwXB1Q2I
	 C4W4OQNxwI9zw==
From: Thorsten Blum <blum@kernel.org>
To: Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	Christophe Leroy <chleroy@kernel.org>,
	Ritesh Harjani <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Benjamin Herrenschmidt <benh@kernel.crashing.org>,
	Jean Delvare <khali@linux-fr.org>
Cc: linuxppc-dev@lists.ozlabs.org,
	Thorsten Blum <blum@kernel.org>
Subject: [PATCH 0/3] macintosh/windfarm: Return -ENOMEM on allocation failure
Date: Sun, 29 Nov 2026 13:50:37 +0100
Message-ID: <20261129125037.1173191-5-blum@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=565; i=blum@kernel.org; h=from:subject; bh=gtmKUzXp2bG+RIrA8tJyeKNjhkD2yzH3InjHJdyIor0=; b=owGbwMvMwCUWt7pQ4caZUj3G02pJDNk88nNZ/S8ZVPp/53u+3+Aj54l59XPeKaQHyTE7rP7Fd fuNe8e6jlIWBjEuBlkxRZYHs37M8C2tqdxkErETZg4rE8gQBi5OAZjIe05GhidxEhdcOXMFZk6s PnkvRFSr8JV0Xepip4jSqupm2WJda0aGlpMS9XW/brzYNyelvcB78g5B0Xe7l99m//3vb41zwKc ILgA=
X-Developer-Key: i=blum@kernel.org; a=openpgp; fpr=1D60735E8AEF3BE473B69D84733678FD8DFEEAD4
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Several windfarm drivers return -ENODEV when kzalloc_obj() fails in
probe. Return -ENOMEM to correctly report the allocation failures.

Thorsten Blum (3):
  macintosh/windfarm: Return -ENOMEM on AD7417 allocation failure
  macintosh/windfarm: Return -ENOMEM on LM87 allocation failure
  macintosh/windfarm: Return -ENOMEM on LM75 allocation failure

 drivers/macintosh/windfarm_ad7417_sensor.c | 2 +-
 drivers/macintosh/windfarm_lm75_sensor.c   | 2 +-
 drivers/macintosh/windfarm_lm87_sensor.c   | 2 +-
 3 files changed, 3 insertions(+), 3 deletions(-)

