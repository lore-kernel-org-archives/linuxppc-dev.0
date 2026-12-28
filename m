Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1AD3606A335
	for <linuxppc-dev@archiver.kernel.org>; Mon, 28 Dec 2026 22:16:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Uw49hE6w
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jyrJf1FJmz2ygm;
	Tue, 29 Dec 2026 09:16:02 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a00:1450:4864:20::62e"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798496162;
	cv=none; b=cpk36nDCyHZnjbq5YMiuDbQjlKpQPSGVgrz+FL03CUydJB+KbnGmgp7MzIpZRozouPXxFigJaTiEOIX6kJqnmuzaYUeao427Y3f/P4kQ6w3XoE8fxJglZplcbSofTXCSQ9JyW2C2yB6r+OLZCbk/uF32Gz/l5CpnRPi3G4Kz+ibYh4NfDFe8XPPEs9ryixOEUzuabGh5xCURWIOje79UqfsGKJgs4EjWHsZqL0LnuHU9UPaGClhnVP6o72aWUzIele6Q6w1uWlHMoo57rRe5g/q29Bwl5koiKF/N4aPnxWXZJGo4tp5O8chcbWqZBlNDPSJoC38Rfb2T962zOdYgtQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798496162; c=relaxed/relaxed;
	bh=44MzWPTKs7I6OslMB01UzM42yXQyZUdTRtACXo1eV3M=;
	h=From:To:Cc:Subject:Date:Message-Id:MIME-Version; b=mNODafZJVOdZnNTRfHkKtlD8G+/Vr4HxoHlGKd8e3s2FNSiQQ45OusEgtSnTzldE79CVvMLAtXq5t1a5VNmQ6V0ilYAZ8vE5WDl7PeoKXQ8Tik/AbakIV4MWIQ+kfKd+3CSfHIuQNYjNxGA4UDHy6Ygwz+rBGvVBYIRjRibggaBgnjFpWhfGaylAkOM3v2c92/Imlzji6zUIvNfgkVqws70DmYlu/L8zlihkUV2b7lHoxzol7h7U87SbPXk1xYe/MprXCF40hXDFNPmmdV7dGPvF3Us+4QrfABhhwvDe8UE3yQt+80d/KEcZAXYIxOMYsZX80bJchHm5iAaClvWfBQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Uw49hE6w; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::62e; helo=mail-ej1-x62e.google.com; envelope-from=utkuerol71@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Uw49hE6w;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2a00:1450:4864:20::62e; helo=mail-ej1-x62e.google.com; envelope-from=utkuerol71@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-ej1-x62e.google.com (mail-ej1-x62e.google.com [IPv6:2a00:1450:4864:20::62e])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jyrJc35BQz2ySN
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 29 Dec 2026 09:15:59 +1100 (AEDT)
Received: by mail-ej1-x62e.google.com with SMTP id a640c23a62f3a-c59a1620ef2so937561566b.1
        for <linuxppc-dev@lists.ozlabs.org>; Mon, 28 Dec 2026 14:15:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798496155; x=1799100955; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=44MzWPTKs7I6OslMB01UzM42yXQyZUdTRtACXo1eV3M=;
        b=Uw49hE6wJRqElKsO7yDbM9PGZAI148xAAwrFJUMoEEdGtTbr5oaJy2Gfk0/pcDKbTJ
         i0LQCBT0M173V2Ut284tfX1dyk1A07yMDLcdAFYOepD0b95d9hF0DSCvqoV0jEIJ4gUt
         TsyPZQcHlcS83jqrO0J9J1TBw++pmfHOs2ZOJ7Fv/GHyHkTQNCi2yuXKGmaYerKvoBDx
         KX9PPnYCD+MQSYW6rhoSAgX98y3nFQRIdtjtL95UsFTxpkZPBFsFF+gwUdyn4syeKyNK
         8f0Y0rG0Tkl3441OAEVHoDPgNAAcNrdgxrjXyJjD0hqYBqxVzzEc1CW1qiNF+azj16FN
         vNWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798496155; x=1799100955;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=44MzWPTKs7I6OslMB01UzM42yXQyZUdTRtACXo1eV3M=;
        b=CuK0g4GrwdC39ZtI1vRhlQDDO6dqMnMTQH4k8diZUmDhzbqXotQXaXvtlrKPKKfcWs
         zoXXW9CSdgXFOAYgjCUIvabe18KvpbfxpLPbMfz3LNt7eVB+jyYHigECnRR9kAcDJH2g
         aq/loLWXqu5NcKhRndh5LJgl7Qw/bQrfnkQGEXSBn42HVnwftQkaQA8Ag2Vg3yFftm/O
         G8T9kYKKwN0SqIyAP/kG8A1jnM7Di50TdX3LymPZoq2dPbiPxO2u/so/WEXG8LFsHOyz
         OKcmCvfH9uUkn4mQQcKZ8f+KJTtSPN/lga1l8jxFg/IzE3Nr5QsstwuBDtN/KYJODJKd
         xoew==
X-Gm-Message-State: AB4q+uFJNkAIvB5FlnI2zP4+FlQS3DF3Rk/erstlWeMXlBrOecnCezWL
	OPPkfm/ezVf0dyPqzsG+81uYmqUrEJpR++KfLVmpDvakMz5C4oU0C14H
X-Gm-Gg: AZFdTZe8JexOsomEQw5QbmfhWpb/aNYePGk1Fn9REVzVElDhDZMw03UhEpALDP+Cyhq
	ButWUwmZfzJF7BzSx+rlQcbeG1qTZ47x9yzR8xF3GXzmK8fGcaKoivGISNOFd6JVxgnvMhBp6Z4
	Q9hsrxGm2sTPGV6scJ3afTG7AdvnKGnkz3Ijh7RzAVKRYPsvqC6sb+L9UeLlQovRn9Fq3yZRbho
	3GIeG4x1rHFhMls8ERLZVfCudZLHqGAVBKnAi21sMgn68ofyHPPj2283La/MNNSihtx3oKRxGdM
	XCDpnFM17i3yPJxpxRhJsK7S4+zmB9Jt17NUNNy0dbTIfbb6Bk4XxypSydNqfg6trXcBnvZ+buS
	jkYoU/LQ9q3IX98aQ7iDBcbYw83zvCl2omrqbkwuK2/9VEMDtlfYNRrKv+oxqBryNu+Sbdfwf9G
	I6zsRm+D9F08qtdAL8vZc/qwy4mCyaaQDmE+FtxQPgbYXMUHBcFiHWX9jP/TPy6F6TUYPHvP7GM
	mhbKFVP/mzM8ybqJXR9IryNjdt2e3/E7r501c203/ZoOcn81jdliXgPNhto+yXCl28wxg+HF2Tj
	8mrho1n6I+WxYU8KEiujP8Vpp1q/wad/83LuBT4Pzx3bph72alq1gbxii+MXBAFNrNaJ3eWP7r9
	40xISKa1Ave0tvaDi+74rYVVS+AKCvIUn/JP3MTtChKNKBXLnUVNNRs/sMNctrmApK+0sKWppWB
	dSoDRAp8yHHhxBJjuzV+fwQUbVSb8+lBfcwb0zHJv8
X-Received: by 2002:a17:907:608d:b0:c55:8a17:785 with SMTP id a640c23a62f3a-c59ea80ee47mr1293474566b.32.1798496155018;
        Mon, 28 Dec 2026 14:15:55 -0800 (PST)
Received: from DESKTOP-NFZVUTU.localdomain ([176.240.168.105])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65ec44sm796130966b.80.2026.12.28.14.15.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 14:15:54 -0800 (PST)
From: Utku Erol <utkuerol71@gmail.com>
To: bpf@vger.kernel.org
Cc: linuxppc-dev@lists.ozlabs.org,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Hari Bathini <hbathini@linux.ibm.com>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	Naveen N Rao <naveen@kernel.org>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Utku Erol <utkuerol71@gmail.com>
Subject: [PATCH bpf 0/2] bpf, powerpc: Fix two PPC32 JIT miscompilations
Date: Tue, 29 Dec 2026 01:15:45 +0300
Message-Id: <20261228221547.711994-1-utkuerol71@gmail.com>
X-Mailer: git-send-email 2.34.1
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
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series fixes two cases where the powerpc32 BPF JIT computes a
different result than the interpreter.

Patch 1 removes the merging of a register MOV with the ALU instruction
that follows it. The merge misses three conditions, one of them being
that the ALU instruction can be a jump target. The register then holds a
different value than the one the verifier tracks, so this is the more
serious of the two.

Patch 2 masks the count of 32-bit shifts by register as RFC 9669
requires. It is the powerpc32 counterpart of the powerpc64 fix:

  https://lore.kernel.org/bpf/20261228182723.664809-1-utkuerol71@gmail.com/

The patches are independent of each other and of the powerpc64 fix.

Both problems were found and fixed with the assistance of an AI coding
tool (Claude Code). The patches were tested under QEMU only, not on
powerpc32 hardware. Reproducers are available to maintainers on request.

Based on the current bpf/master, see base-commit below.

Utku Erol (2):
  bpf, powerpc: Do not merge MOV with the next ALU instruction on PPC32
  bpf, powerpc: Mask the count of 32-bit shifts by register on PPC32

 arch/powerpc/net/bpf_jit_comp32.c | 24 +++++++++++-------------
 1 file changed, 11 insertions(+), 13 deletions(-)


base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e
-- 
2.34.1


