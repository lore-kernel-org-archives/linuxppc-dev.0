Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EE7B606A31C
	for <linuxppc-dev@archiver.kernel.org>; Sun, 29 Nov 2026 12:51:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V4xFRw2X
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jcn8P1c1jz2xLt;
	Sun, 29 Nov 2026 23:51:17 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1795956677;
	cv=none; b=WowSeQZFJhnHjA7yQS7d/Apf5SR938QKET3GDo0IvFjoE09Y2lgLVDNFORZ0aEUieP70doXB1l/pzvAx3H3WIVwMRUCBMORKWw9pRko9EfF+4Do8w/PNpd36Pl5FA5bqtMcERAFVfIL5Y2dvmMJGrN5mIHPla50ijJ5N2fiM/bksmqNANxpNAclqzPv6L2Do9yhJat1ZkgqhC9VrKl5aQXAgLVmlMmFRbneyjNu3zkXk62LvCPMg//jPNhXdealBcO90ZjZ1GF52+yBpgWgjGcM2XlkPSCQjSmozRaCgZnvuj5I160Zl9reas6nctRPt/DCke2SVHlS5KUpnnQ0yYg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1795956677; c=relaxed/relaxed;
	bh=1UNGMOdzNnfCY57ks1zRClzUXRga+5aaxHOFqXf0Iss=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=LZs3ZB6HIq9VD4MEiys8+FzC/RYq5spykjy6GbJZBoqwI9I+pfzl1y0M3z7HjpnTfF4/Egkve4+yCbSCftkoqqyVYAMN0ymYhTuPTVKkpw0zNKyQ++97G6wfd1wIeeSh5AxeC+zWbkGsk8dOx5zZV/0d7TbToh96bkLfzW5+d5Tcea2o4WKMCALSkFJCK8dpFqh0iborwsgZxeboLWXtvGReYoihdICfzTNhe+BDTqzDyFMkVSaW36nzS4Im8S93xjDD80kBLZ7rDyV3eLQlKbd1Vcg8Rnil7D1tMkwQE5RnO7kyvAsWkYx1eC0RvmqCGcFkWz7J6Xm4OfQwtMiAbg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V4xFRw2X; dkim-atps=neutral; spf=pass (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=blum@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V4xFRw2X;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=blum@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jcn8N4Y9Pz2xLq
	for <linuxppc-dev@lists.ozlabs.org>; Sun, 29 Nov 2026 23:51:16 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E174061151;
	Sun, 29 Nov 2026 12:51:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2C4BE1F000C1;
	Sun, 29 Nov 2026 12:51:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795956673;
	bh=1UNGMOdzNnfCY57ks1zRClzUXRga+5aaxHOFqXf0Iss=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=V4xFRw2XyzY/wk3uYidN2LrqG7aANLU8toDeqYEq09SVM8eXmlkyLIYv6UrKyPw5x
	 VDprILt1RhUAqAXtrlKrHhLnApyy3kvKc3lsm0WCcTpRNegCfBa88pIAw6RTW8YeoV
	 S4Uf2RbaIDv8unyGPMqrkdFg3b2qJ8x35Cl0BeFxVr+4/hBVH6UmTm+wqpdgU+7mpV
	 7HI63ujjLTTOKbUgI+1R411M7dYPfftbvw8On3jwoMT9qTE3bU9+qzfUB4m8TWoSlJ
	 n7g23/wPB/iaoTdhANVvFmvGOpbOiXq5WA9ln07UTZrJE6VP2dcvqOSRyR5OuGm0No
	 usLDH2S3mThsQ==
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
Subject: [PATCH 1/3] macintosh/windfarm: Return -ENOMEM on AD7417 allocation failure
Date: Sun, 29 Nov 2026 13:50:38 +0100
Message-ID: <20261129125037.1173191-6-blum@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261129125037.1173191-5-blum@kernel.org>
References: <20261129125037.1173191-5-blum@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=778; i=blum@kernel.org; h=from:subject; bh=Nep4jaEi1prtKvklyVr4WZAVzu7KgJwvyiM1F37j2T4=; b=owGbwMvMwCUWt7pQ4caZUj3G02pJDNk88vOlm1cIVE0J//mmUcGxzNeKZc9L9WuXf7zdtino6 +0VBz897ChlYRDjYpAVU2R5MOvHDN/SmspNJhE7YeawMoEMYeDiFICJTFFkZFjp+KzpNd9l908c vQe/ST9XqDF5OeOzyNfnDTMudE+3U5vP8E9HR/7SH2XNlH+sO294VE9QLJ8Y/7WihUn0icV0Wct r/9gB
X-Developer-Key: i=blum@kernel.org; a=openpgp; fpr=1D60735E8AEF3BE473B69D84733678FD8DFEEAD4
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Return -ENOMEM instead of -ENODEV when kzalloc_obj() fails in
wf_ad7417_probe().

Fixes: 850dc32168a9 ("powerpc/windfarm: Add ad7417 sensor")
Signed-off-by: Thorsten Blum <blum@kernel.org>
---
 drivers/macintosh/windfarm_ad7417_sensor.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/macintosh/windfarm_ad7417_sensor.c b/drivers/macintosh/windfarm_ad7417_sensor.c
index 4bae07ca6669..ed91e5bdee76 100644
--- a/drivers/macintosh/windfarm_ad7417_sensor.c
+++ b/drivers/macintosh/windfarm_ad7417_sensor.c
@@ -262,7 +262,7 @@ static int wf_ad7417_probe(struct i2c_client *client)
 
 	pv = kzalloc_obj(struct wf_ad7417_priv);
 	if (pv == NULL)
-		return -ENODEV;
+		return -ENOMEM;
 
 	kref_init(&pv->ref);
 	mutex_init(&pv->lock);

