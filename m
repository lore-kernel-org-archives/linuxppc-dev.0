Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 583B5607B8E9
	for <linuxppc-dev@archiver.kernel.org>; Mon, 21 Dec 2026 18:23:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Wpg7CEs9
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jtRTV0c9bz3c2Z;
	Tue, 22 Dec 2026 05:23:26 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a00:1450:4864:20::32d"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797877406;
	cv=none; b=LS2kLVIxX/VWNuDKMEvsJAgJ/tB/pduPV5sUxXfZLYbYePLRVxeAcRhSBu/UKPNdrBbY39wcKoAgeqWbyXXK+aELYqFY5GV8k1/mZq1X8BMlc2/tjd7nC9sDxqukIwK02U+1CGwE8QWcTM6que+yZr4HnhswId1fF9+9y7WOIgIBJXaPx43ssTXeirkW0FdXy7S/hU2PS9A+IZKRYzPMQNqofOVamjI6x10psE4SHTlHa+Jh0BSRnMf4Ie/mNEOVuZXPVImGBb1kc1uFKWxTZ9z0Fx20hQCbB4LpRB2NXEUAhfh9L/CtTDuNPGtrYOSJhGW8AkHPkJhW0OUm3UaDew==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797877406; c=relaxed/relaxed;
	bh=QzJFdCxajhTRJ/MqlZ4Z2xo7mZjB1lMNUNCuTU3W+2U=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type; b=mSzQ9LWDvCABpyaW+fgAaywPy9Iugs49LxD1/MDuDXnqfXk7egMfoky1e5yetcdIjrdxwsAKNrpZBJ6DdWUe5ZnRxeU1Xk1fRRgDQK7zO7JMOJebJVsuyhM2skcfzdPhkqWXUHC5y6gHQWnw1lVEQYXRJjZINKvx+P8Gv2oNgO5rlpXQM0xK451+5ZpOqrKafwbGJVr2B4+TXVwLxln0ZPDO4lh0N0A+WhB816/xdu66ac8+9YuZV5rycukP35p/lpEWNShzkRbjhOxilnSwbqPg5GWaPfNgi6TnEJ1nCYqgWRXhrU23WVDPM6eaC92ULxsJqVY9qNpcXe+waJ9MRA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=baylibre.com; dkim=pass (2048-bit key; secure) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Wpg7CEs9; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::32d; helo=mail-wm1-x32d.google.com; envelope-from=ukleinek@baylibre.com; receiver=lists.ozlabs.org) smtp.mailfrom=baylibre.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; secure) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Wpg7CEs9;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=baylibre.com (client-ip=2a00:1450:4864:20::32d; helo=mail-wm1-x32d.google.com; envelope-from=ukleinek@baylibre.com; receiver=lists.ozlabs.org)
Received: from mail-wm1-x32d.google.com (mail-wm1-x32d.google.com [IPv6:2a00:1450:4864:20::32d])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jtRTP6tBxz3c2W
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 22 Dec 2026 05:23:20 +1100 (AEDT)
Received: by mail-wm1-x32d.google.com with SMTP id 5b1f17b1804b1-4bcb9d0f8c0so3308485e9.0
        for <linuxppc-dev@lists.ozlabs.org>; Mon, 21 Dec 2026 10:23:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797877397; x=1798482197; darn=lists.ozlabs.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QzJFdCxajhTRJ/MqlZ4Z2xo7mZjB1lMNUNCuTU3W+2U=;
        b=Wpg7CEs9FHrLaLVgC69LjOP2jiZoGk4VBE8CFn+LtZmSGSYK/pKmjU30wpv43WK9OX
         KahbrMhNC/5etjdpBjJY5xDg1U333/zGlFAoVz/+/xGcXaLvhdnVOXOzwWv8ENZgO5AR
         3oyiorIEH1adhRmWaVlIAWWFZGpGSNkobxJQBrrTCLd6es5vK7D5AC2HRLMtkDj7E4rR
         KWZ6JtcfCbGGqQX42vdHvv3hUX89gTiUs50WZd958vXiRegGRpvuVmfkeEg0p1xWVeqR
         iMPbjZWTspVk/jbbKic4mM5NYsPNmPojVv63wbjsDmSbcULgDfGHzXYviFqmJYLbhACh
         Uu0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797877397; x=1798482197;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QzJFdCxajhTRJ/MqlZ4Z2xo7mZjB1lMNUNCuTU3W+2U=;
        b=JqVt2i7kAZZ+gXbmPzzHxBu2dX5RhbOKQOj+q35otvoj38M4yKYSbRAR6g8WA170y5
         dlEa6Wa2SuKenVD9VxupK/N/i40c9TE2oJR8J/6sy8FolNjup4J76V14pHIJx1UvGz+0
         GtLREzsFA4EFrzwKaevfZYozNK0n9s+Xa7SXEJuKZq+XIoDMJi3hy8d15FDkvMRFZibC
         yAEDHO0xMCcoTy+dDXUnwMUaxfSL9Hq5WydmQ1Re7a5UT9fj9WYqG+14SMf0gZCudkkv
         R7QaJOAJ3HTq8HhAyqs2Glc4ebxDUln3djfbjxUdc7glNenF8MzHfresp+vnMIwE68li
         7hEw==
X-Forwarded-Encrypted: i=1; AL+hErH/QAvhH9R1hVTDB4d2hc+FkhlEG7nmF+ppUo+kmLuWuDDLTWH28NAtnXiSa1lKjXR17bnkVGLGjbY+kCI=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uFLJDjlVtZIzgmFi+JOGfWu37yl7Y6Gcba2oOffkjXXurMOlTY8
	R9T8h3PaLWRNhtZp5g58RI7CVEZAH5mEC6VIE//pPtwq8imV5e8hEGQ4XqrYWolKp/U=
X-Gm-Gg: AZFdTZfgUM9C6bgFA5FkNqLt7o18utLD77sfaZsOD1Lo53DlQQBDOybYZVwsZL+99C0
	Ma3RyQeUasx9HkX8ESc5NZv+zAvOUtHO5cY4kBJruJ3UcbhQZp+3fKWc5OKIkCwBIkD9/C+E7Hz
	NQn0JezyfZTg0GWDl4XC2ub80HsYJvYKKkfhUA1OFgNZvccuLJe5L9eKJnSHKyXP8pNkLNgmOhU
	oQzXbi28nUdxuTAIt4vbrueiS/Q7sTPqGhfrJK3sYqib1/52f/+r+k9ZfVE5vQPRfhMpPvm092y
	oJvV7ekOroVa3J2pxX9N5q6LbP6WrPaOwG4NK8UfD6i49A7Bj5aEpxw0E+9PDwVtAG5HE1rc5bQ
	yEhhtQ8m3/TXQRcYlLfvMjxxAc4H9ifuW3qVy7qlONLULz75SLXInP8PjUS54imkDVgy9KZix9e
	SxbcYybqkxFHjuWCZT6f6Ae0vnZx4AntmcSEtT0D0R81i4XYwqGonz2e8H064hUzL5vsdQrpFe8
	/d2W8x0N0+cgLoLixrQK6ey3yHoREH1Wo9YnGs64kG0WHoreknBi0RztgEPT3qcvQS8Uieo2jnw
	reZR/Wp7OqfSGTWPiGr6Zkr+sTtj7hrYY+teysu17Damrsv+4RTPHRLInJWlnB8x91g/ZXi47IG
	cEHs23OBfltpNKG2nM62ta/pz8xLAdU+XJ704TA==
X-Received: by 2002:a05:600c:3501:b0:4bc:1cc8:9500 with SMTP id 5b1f17b1804b1-4bdccf635a4mr17100965e9.15.1797877395986;
        Mon, 21 Dec 2026 10:23:15 -0800 (PST)
Received: from localhost (p200300f65f125a08a1e0613b61f67ce7.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:a1e0:613b:61f6:7ce7])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff9fd21dasm384229f8f.47.2026.12.21.10.23.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 10:23:15 -0800 (PST)
From: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>
Cc: Shenghao Ding <shenghao-ding@ti.com>,
	Kevin Lu <kevin-lu@ti.com>,
	Baojun Xu <baojun.xu@ti.com>,
	Sen Wang <sen@ti.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org,
	Oder Chiou <oder_chiou@realtek.com>,
	David Rhodes <david.rhodes@cirrus.com>,
	Richard Fitzgerald <rf@opensource.cirrus.com>,
	=?utf-8?q?Martin_Povi=C5=A1er?= <povik+lin@cutebit.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Kevin Cernekee <cernekee@chromium.org>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Srinivas Kandagatla <srini@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Kunihiko Hayashi <hayashi.kunihiko@socionext.com>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	patches@opensource.cirrus.com,
	asahi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-arm-msm@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	Vijendar Mukunda <Vijendar.Mukunda@amd.com>,
	Venkata Prasad Potturu <venkataprasad.potturu@amd.com>,
	Lars-Peter Clausen <lars@metafoo.de>,
	=?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>,
	Cheng-Yi Chiang <cychiang@chromium.org>,
	Tzung-Bi Shih <tzungbi@kernel.org>,
	Guenter Roeck <groeck@chromium.org>,
	Benson Leung <bleung@chromium.org>,
	Herve Codina <herve.codina@bootlin.com>,
	Kiseok Jo <kiseok.jo@irondevice.com>,
	Hyunuk Son <hyunuk.son@irondevice.com>,
	chrome-platform@lists.linux.dev,
	Support Opensource <support.opensource@diasemi.com>,
	Karl Asseily <karl@asseily.com>,
	Cezary Rojewski <cezary.rojewski@intel.com>,
	Peter Ujfalusi <peter.ujfalusi@linux.intel.com>,
	Bard Liao <yung-chuan.liao@linux.intel.com>,
	Kai Vehmanen <kai.vehmanen@linux.intel.com>,
	Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
	Daniel Baluta <daniel.baluta@nxp.com>,
	sound-open-firmware@alsa-project.org,
	linux-rpi-kernel@lists.infradead.org,
	linux-mips@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	imx@lists.linux.dev,
	linux-renesas-soc@vger.kernel.org,
	sophgo@lists.linux.dev,
	linux-riscv@lists.infradead.org,
	spacemit@lists.linux.dev,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-sunxi@lists.linux.dev,
	linux-tegra@vger.kernel.org,
	linux-omap@vger.kernel.org
Subject: [PATCH 0/6] ASoC: Various improvements around *_device_id arrays
Date: Mon, 21 Dec 2026 19:22:53 +0100
Message-ID: <cover.1797875522.git.u.kleine-koenig@baylibre.com>
X-Mailer: git-send-email 2.53.0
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=29227; i=u.kleine-koenig@baylibre.com; h=from:subject:message-id; bh=Aof8TXbJvsAWcXSOpQkp61vXqkOMD24ZB5+TtKXy8Ec=; b=owEBbQGS/pANAwAKAY+A+1h9Ev5OAcsmYgBrKW59J0q9e4oHsN0AAYfcKyfvZ8lZuYYgLb+oq njrvplhpGSJATMEAAEKAB0WIQQ/gaxpOnoeWYmt/tOPgPtYfRL+TgUCaylufQAKCRCPgPtYfRL+ To/RB/9O7yCux4mbPrm4xu6yBw9Jk981UthGxC+Ul3ZxNiLpKBd3/MZotL9v8NIuQEB+JxDMxqA U//Po4RT8SCZ0RuNc65ZXgaE408xrcjcPD71aEwuuNv2bhwmXdKNO9ihweQBMfzBI3xWeJ5zk1w fYyLLpQqWl/k1tJhgoJnOvLNH+SuPyla9ZnCvxm2wrA8oUwx0oniJ7WkwQhl2Z9UNgRkTSZtIa9 lA7izLAmbRiCgygETXPxJvE+eqmxZnC7ur/Wn7I1RenSVS3RiEqwRTvYvpcvltfhqerptXjls/9 I7B4P+4K/yoFozO8SFlXiabDvc39wgD2N2wy7h4Cmknl2n8g
X-Developer-Key: i=u.kleine-koenig@baylibre.com; a=openpgp; fpr=0D2511F322BFAB1C1580266BE2DCDD9132669BD6
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

I want to make .driver_data for various *_device_id structs an anonymous
union. See
https://lore.kernel.org/all/cover.1780048925.git.u.kleine-koenig@baylibre.com/
for a more verbose description of the quest. The overall goal is to
improve on type-safety and handle platforms with
sizeof(void*) > sizeof(long) [1].

To be able to do that, all the structs must use designated
initializers---this is only a small downside because designated
initializers are generally better readable for humans.

This series converts the drivers below sound/soc to these designated
initializers, with a few changes left and right of that.

The last patch is only about unifying how the various *_device_id are
written. If you consider that churn, just drop it. It's not important
for my quest.

There are a few false-positive checkpatch errors due to missing context.
A few more warnings about un-documented (sic) DT compatible strings are
already preexisting. Only one warning is justified: One line length is
increased to 101 chars (patch #5, sound/soc/intel/atom/sst/sst_acpi.c).
Once we have .driver_data_ptr in the respective struct, this can be
fixed. I think having this slightly too long line is ok in the meantime.

The get_maintainers.pl output for the sixth patch was immense, I cut
that down to just the sound maintainers and the lists. Also for the other
patches I removed the suggested recipents that just authored some changes there
without a further role.

Best regards
Uwe

[1] This is about CHERI[2]. These machines are not yet supported by Linux
    but this is being worked on. This series is nice because it has
    benefit for mainline and paves the way for CHERI at the same time.
[2] https://lwn.net/Articles/1037974/

Uwe Kleine-König (6):
  ASoC: pcm179x-spi: Explicitly use PCM1792A instead of 0 in device-id
    array
  ASoC: rt5677: Drop duplicate ACPI device id
  ASoC: Drop __maybe_unused for various *_device_id
  ASoC: Drop unused assignment of *_device_id driver_data
  ASoC: Use designated initializers for *_device_id arrays
  ASoC: Unify style of various *_device_id arrays

 sound/soc/adi/axi-i2s.c                       |  4 +-
 sound/soc/adi/axi-spdif.c                     |  4 +-
 sound/soc/amd/acp-da7219-max98357a.c          |  6 +-
 sound/soc/amd/acp-es8336.c                    |  4 +-
 sound/soc/amd/acp-rt5645.c                    |  4 +-
 sound/soc/amd/acp3x-rt5682-max9836.c          |  8 +--
 sound/soc/apple/mca.c                         |  6 +-
 sound/soc/atmel/atmel-classd.c                |  7 +--
 sound/soc/atmel/atmel-i2s.c                   |  1 -
 sound/soc/atmel/atmel-pdmic.c                 |  7 +--
 sound/soc/atmel/atmel_wm8904.c                |  2 +-
 sound/soc/atmel/mchp-pdmc.c                   |  7 +--
 sound/soc/atmel/mikroe-proto.c                |  4 +-
 sound/soc/atmel/sam9g20_wm8731.c              |  2 +-
 sound/soc/atmel/sam9x5_wm8731.c               |  4 +-
 sound/soc/atmel/tse850-pcm5142.c              |  2 +-
 sound/soc/au1x/db1200.c                       | 24 ++++----
 sound/soc/bcm/bcm2835-i2s.c                   |  5 +-
 sound/soc/bcm/bcm63xx-i2s-whistler.c          |  2 +-
 sound/soc/bcm/cygnus-ssp.c                    |  2 +-
 sound/soc/cirrus/ep93xx-i2s.c                 |  2 +-
 sound/soc/codecs/ac97.c                       |  2 +-
 sound/soc/codecs/ad1836.c                     | 12 ++--
 sound/soc/codecs/ad193x-spi.c                 | 12 ++--
 sound/soc/codecs/adau1372-spi.c               |  2 +-
 sound/soc/codecs/adau1373.c                   |  2 +-
 sound/soc/codecs/adau1701.c                   |  2 +-
 sound/soc/codecs/adau1761-i2c.c               | 10 ++--
 sound/soc/codecs/adau1761-spi.c               | 18 +++---
 sound/soc/codecs/adau1781-i2c.c               |  6 +-
 sound/soc/codecs/adau1781-spi.c               | 10 ++--
 sound/soc/codecs/adau1977-i2c.c               |  2 +-
 sound/soc/codecs/adau1977-spi.c               |  8 +--
 sound/soc/codecs/adau7002.c                   |  6 +-
 sound/soc/codecs/adau7118-hw.c                |  2 +-
 sound/soc/codecs/adau7118-i2c.c               |  2 +-
 sound/soc/codecs/adav801.c                    |  2 +-
 sound/soc/codecs/ads117x.c                    |  2 +-
 sound/soc/codecs/ak4104.c                     |  4 +-
 sound/soc/codecs/ak4118.c                     |  4 +-
 sound/soc/codecs/ak4375.c                     |  2 +-
 sound/soc/codecs/ak4458.c                     |  6 +-
 sound/soc/codecs/ak4554.c                     |  2 +-
 sound/soc/codecs/ak4613.c                     |  4 +-
 sound/soc/codecs/ak4619.c                     |  4 +-
 sound/soc/codecs/ak4642.c                     |  8 +--
 sound/soc/codecs/ak5386.c                     |  2 +-
 sound/soc/codecs/ak5558.c                     |  4 +-
 sound/soc/codecs/alc5623.c                    |  2 +-
 sound/soc/codecs/alc5632.c                    |  2 +-
 sound/soc/codecs/aw87390.c                    |  2 +-
 sound/soc/codecs/aw88399.c                    |  4 +-
 sound/soc/codecs/bd28623.c                    |  8 +--
 sound/soc/codecs/bt-sco.c                     |  6 +-
 sound/soc/codecs/chv3-codec.c                 |  2 +-
 sound/soc/codecs/cros_ec_codec.c              |  4 +-
 sound/soc/codecs/cs35l32.c                    |  5 +-
 sound/soc/codecs/cs35l33.c                    |  5 +-
 sound/soc/codecs/cs35l34.c                    |  4 +-
 sound/soc/codecs/cs35l35.c                    |  5 +-
 sound/soc/codecs/cs35l36.c                    |  5 +-
 sound/soc/codecs/cs35l41-i2c.c                |  7 +--
 sound/soc/codecs/cs35l41-spi.c                | 19 +++----
 sound/soc/codecs/cs35l45-i2c.c                |  2 +-
 sound/soc/codecs/cs35l45-spi.c                |  6 +-
 sound/soc/codecs/cs35l56-i2c.c                |  6 +-
 sound/soc/codecs/cs35l56-spi.c                |  8 +--
 sound/soc/codecs/cs4234.c                     |  2 +-
 sound/soc/codecs/cs4265.c                     |  2 +-
 sound/soc/codecs/cs4270.c                     |  2 +-
 sound/soc/codecs/cs4271.c                     |  2 +-
 sound/soc/codecs/cs42l42-i2c.c                | 17 +++---
 sound/soc/codecs/cs42l51-i2c.c                |  2 +-
 sound/soc/codecs/cs42l52.c                    |  4 +-
 sound/soc/codecs/cs42l56.c                    |  2 +-
 sound/soc/codecs/cs42l73.c                    |  5 +-
 sound/soc/codecs/cs42l83-i2c.c                |  8 +--
 sound/soc/codecs/cs42l84.c                    |  4 +-
 sound/soc/codecs/cs42xx8-i2c.c                |  4 +-
 sound/soc/codecs/cs42xx8-spi.c                |  4 +-
 sound/soc/codecs/cs43130.c                    | 15 +++--
 sound/soc/codecs/cs4341.c                     | 10 ++--
 sound/soc/codecs/cs4349.c                     |  5 +-
 sound/soc/codecs/cs48l32.c                    |  8 +--
 sound/soc/codecs/cs530x-i2c.c                 |  2 +-
 sound/soc/codecs/cs530x-spi.c                 | 16 +++---
 sound/soc/codecs/cs53l30.c                    |  5 +-
 sound/soc/codecs/cx2072x.c                    |  4 +-
 sound/soc/codecs/da7213.c                     |  6 +-
 sound/soc/codecs/da7219.c                     |  4 +-
 sound/soc/codecs/da9055.c                     |  2 +-
 sound/soc/codecs/dmic.c                       |  4 +-
 sound/soc/codecs/es7202.c                     |  2 +-
 sound/soc/codecs/es8311.c                     |  2 +-
 sound/soc/codecs/es8316.c                     | 10 ++--
 sound/soc/codecs/es8323.c                     |  2 +-
 sound/soc/codecs/es8326.c                     |  8 +--
 sound/soc/codecs/es8375.c                     |  9 ++-
 sound/soc/codecs/es8389.c                     |  2 +-
 sound/soc/codecs/es9039q2m.c                  |  2 +-
 sound/soc/codecs/fs210x.c                     |  4 +-
 sound/soc/codecs/gtm601.c                     |  6 +-
 sound/soc/codecs/hdac_hdmi.c                  |  3 +-
 sound/soc/codecs/ics43432.c                   |  4 +-
 sound/soc/codecs/idt821034.c                  |  4 +-
 sound/soc/codecs/inno_rk3036.c                |  8 +--
 sound/soc/codecs/jz4725b.c                    |  2 +-
 sound/soc/codecs/jz4740.c                     |  2 +-
 sound/soc/codecs/jz4760.c                     |  2 +-
 sound/soc/codecs/jz4770.c                     |  2 +-
 sound/soc/codecs/lochnagar-sc.c               |  2 +-
 sound/soc/codecs/lpass-rx-macro.c             |  1 -
 sound/soc/codecs/lpass-va-macro.c             |  2 +-
 sound/soc/codecs/lpass-wsa-macro.c            |  2 +-
 sound/soc/codecs/ma5311.c                     |  3 +-
 sound/soc/codecs/max9759.c                    |  2 +-
 sound/soc/codecs/max98088.c                   |  6 +-
 sound/soc/codecs/max98090.c                   |  6 +-
 sound/soc/codecs/max98095.c                   |  2 +-
 sound/soc/codecs/max98357a.c                  |  8 +--
 sound/soc/codecs/max98371.c                   |  3 +-
 sound/soc/codecs/max98373-i2c.c               |  7 +--
 sound/soc/codecs/max98373-sdw.c               |  8 +--
 sound/soc/codecs/max98388.c                   |  7 +--
 sound/soc/codecs/max98390.c                   |  9 ++-
 sound/soc/codecs/max98396.c                   | 11 ++--
 sound/soc/codecs/max98504.c                   |  2 +-
 sound/soc/codecs/max98520.c                   |  3 +-
 sound/soc/codecs/max9860.c                    |  2 +-
 sound/soc/codecs/max9867.c                    |  2 +-
 sound/soc/codecs/max98925.c                   |  2 +-
 sound/soc/codecs/max98926.c                   |  2 +-
 sound/soc/codecs/max98927.c                   |  7 +--
 sound/soc/codecs/msm8916-wcd-analog.c         |  1 -
 sound/soc/codecs/msm8916-wcd-digital.c        |  1 -
 sound/soc/codecs/mt6351.c                     |  4 +-
 sound/soc/codecs/mt6358.c                     |  6 +-
 sound/soc/codecs/mt6660.c                     |  8 +--
 sound/soc/codecs/nau8310.c                    |  6 +-
 sound/soc/codecs/nau8315.c                    |  8 +--
 sound/soc/codecs/nau8325.c                    |  4 +-
 sound/soc/codecs/nau8360.c                    |  6 +-
 sound/soc/codecs/nau8540.c                    |  4 +-
 sound/soc/codecs/nau8810.c                    |  6 +-
 sound/soc/codecs/nau8821.c                    |  8 +--
 sound/soc/codecs/nau8822.c                    |  2 +-
 sound/soc/codecs/nau8824.c                    |  8 +--
 sound/soc/codecs/nau8825.c                    |  8 +--
 sound/soc/codecs/ntp8835.c                    |  4 +-
 sound/soc/codecs/ntp8918.c                    |  4 +-
 sound/soc/codecs/pcm1681.c                    |  2 +-
 sound/soc/codecs/pcm1789-i2c.c                |  2 +-
 sound/soc/codecs/pcm179x-i2c.c                |  6 +-
 sound/soc/codecs/pcm179x-spi.c                | 20 +++----
 sound/soc/codecs/pcm186x-spi.c                |  8 +--
 sound/soc/codecs/pcm3060-i2c.c                |  4 +-
 sound/soc/codecs/pcm3060-spi.c                |  4 +-
 sound/soc/codecs/pcm3168a-i2c.c               |  8 +--
 sound/soc/codecs/pcm3168a-spi.c               |  6 +-
 sound/soc/codecs/pcm5102a.c                   |  2 +-
 sound/soc/codecs/pcm512x-i2c.c                | 24 ++++----
 sound/soc/codecs/pcm512x-spi.c                | 22 ++++----
 sound/soc/codecs/pcm6240.c                    | 38 ++++++-------
 sound/soc/codecs/peb2466.c                    |  4 +-
 sound/soc/codecs/rk3308_codec.c               |  6 +-
 sound/soc/codecs/rk3328_codec.c               |  8 +--
 sound/soc/codecs/rt1011.c                     |  4 +-
 sound/soc/codecs/rt1015.c                     |  4 +-
 sound/soc/codecs/rt1015p.c                    |  8 +--
 sound/soc/codecs/rt1016.c                     |  4 +-
 sound/soc/codecs/rt1019.c                     |  8 +--
 sound/soc/codecs/rt1305.c                     |  8 +--
 sound/soc/codecs/rt1308.c                     |  4 +-
 sound/soc/codecs/rt1318.c                     |  4 +-
 sound/soc/codecs/rt274.c                      |  6 +-
 sound/soc/codecs/rt286.c                      |  4 +-
 sound/soc/codecs/rt298.c                      |  4 +-
 sound/soc/codecs/rt5514-spi.c                 |  4 +-
 sound/soc/codecs/rt5514.c                     |  4 +-
 sound/soc/codecs/rt5616.c                     |  4 +-
 sound/soc/codecs/rt5631.c                     |  4 +-
 sound/soc/codecs/rt5640.c                     | 14 ++---
 sound/soc/codecs/rt5645.c                     | 14 ++---
 sound/soc/codecs/rt5651.c                     |  6 +-
 sound/soc/codecs/rt5659.c                     |  8 +--
 sound/soc/codecs/rt5660.c                     |  6 +-
 sound/soc/codecs/rt5663.c                     |  4 +-
 sound/soc/codecs/rt5665.c                     |  8 +--
 sound/soc/codecs/rt5668.c                     |  4 +-
 sound/soc/codecs/rt5670.c                     |  6 +-
 sound/soc/codecs/rt5677-spi.c                 |  8 +--
 sound/soc/codecs/rt5677.c                     |  5 +-
 sound/soc/codecs/rt5682-i2c.c                 |  4 +-
 sound/soc/codecs/rt5682s.c                    |  8 +--
 sound/soc/codecs/rt9120.c                     |  4 +-
 sound/soc/codecs/rt9123.c                     |  6 +-
 sound/soc/codecs/rt9123p.c                    |  6 +-
 sound/soc/codecs/rtq9124.c                    |  2 +-
 sound/soc/codecs/rtq9128.c                    |  2 +-
 sound/soc/codecs/sgtl5000.c                   |  3 +-
 sound/soc/codecs/simple-amplifier.c           |  8 +--
 sound/soc/codecs/simple-mux.c                 |  2 +-
 sound/soc/codecs/sma1303.c                    |  2 +-
 sound/soc/codecs/sma1307.c                    |  1 -
 sound/soc/codecs/spdif_receiver.c             |  2 +-
 sound/soc/codecs/spdif_transmitter.c          |  2 +-
 sound/soc/codecs/src4xxx-i2c.c                |  6 +-
 sound/soc/codecs/ssm2305.c                    |  2 +-
 sound/soc/codecs/ssm2518.c                    |  2 +-
 sound/soc/codecs/ssm2602-i2c.c                |  6 +-
 sound/soc/codecs/ssm2602-spi.c                |  2 +-
 sound/soc/codecs/ssm3515.c                    |  2 +-
 sound/soc/codecs/ssm4567.c                    |  6 +-
 sound/soc/codecs/sta32x.c                     |  2 +-
 sound/soc/codecs/sta350.c                     |  2 +-
 sound/soc/codecs/sta529.c                     |  2 +-
 sound/soc/codecs/sti-sas.c                    |  2 +-
 sound/soc/codecs/tas2552.c                    |  4 +-
 sound/soc/codecs/tas2562.c                    |  8 +--
 sound/soc/codecs/tas2764.c                    |  2 +-
 sound/soc/codecs/tas2770.c                    |  2 +-
 sound/soc/codecs/tas2780.c                    |  2 +-
 sound/soc/codecs/tas2781-i2c.c                | 47 ++++++++--------
 sound/soc/codecs/tas5086.c                    |  2 +-
 sound/soc/codecs/tas571x.c                    | 18 +++---
 sound/soc/codecs/tas5720.c                    |  8 +--
 sound/soc/codecs/tas5805m.c                   |  2 +-
 sound/soc/codecs/tas6424.c                    |  4 +-
 sound/soc/codecs/tas675x.c                    |  2 +-
 sound/soc/codecs/tda7419.c                    |  2 +-
 sound/soc/codecs/tfa9879.c                    |  2 +-
 sound/soc/codecs/tlv320adc3xxx.c              |  6 +-
 sound/soc/codecs/tlv320adcx140.c              |  8 +--
 sound/soc/codecs/tlv320aic23-i2c.c            |  3 +-
 sound/soc/codecs/tlv320aic31xx.c              |  4 +-
 sound/soc/codecs/tlv320aic32x4-spi.c          |  4 +-
 sound/soc/codecs/tlv320aic3x-i2c.c            |  4 +-
 sound/soc/codecs/tlv320aic3x-spi.c            | 14 ++---
 sound/soc/codecs/tlv320dac33.c                |  7 +--
 sound/soc/codecs/tpa6130a2.c                  |  4 +-
 sound/soc/codecs/ts3a227e.c                   |  6 +-
 sound/soc/codecs/tscs42xx.c                   |  4 +-
 sound/soc/codecs/tscs454.c                    |  2 +-
 sound/soc/codecs/uda1380.c                    |  2 +-
 sound/soc/codecs/wcd938x.c                    |  2 +-
 sound/soc/codecs/wcd939x.c                    |  2 +-
 sound/soc/codecs/wm8510.c                     |  2 +-
 sound/soc/codecs/wm8523.c                     |  2 +-
 sound/soc/codecs/wm8711.c                     |  2 +-
 sound/soc/codecs/wm8728.c                     |  2 +-
 sound/soc/codecs/wm8731-i2c.c                 |  2 +-
 sound/soc/codecs/wm8731-spi.c                 |  2 +-
 sound/soc/codecs/wm8737.c                     |  3 +-
 sound/soc/codecs/wm8741.c                     |  2 +-
 sound/soc/codecs/wm8750.c                     | 10 ++--
 sound/soc/codecs/wm8753.c                     |  2 +-
 sound/soc/codecs/wm8770.c                     |  2 +-
 sound/soc/codecs/wm8776.c                     |  2 +-
 sound/soc/codecs/wm8782.c                     |  2 +-
 sound/soc/codecs/wm8804-i2c.c                 |  8 +--
 sound/soc/codecs/wm8804-spi.c                 |  2 +-
 sound/soc/codecs/wm8903.c                     |  4 +-
 sound/soc/codecs/wm8904.c                     |  5 +-
 sound/soc/codecs/wm8940.c                     |  2 +-
 sound/soc/codecs/wm8960.c                     | 10 ++--
 sound/soc/codecs/wm8961.c                     |  6 +-
 sound/soc/codecs/wm8962.c                     |  2 +-
 sound/soc/codecs/wm8974.c                     |  4 +-
 sound/soc/codecs/wm8978.c                     |  2 +-
 sound/soc/codecs/wm8995.c                     |  1 -
 sound/soc/codecs/wsa883x.c                    |  1 -
 sound/soc/codecs/wsa885x.c                    |  9 +--
 sound/soc/codecs/zl38060.c                    |  8 +--
 sound/soc/dwc/dwc-i2s.c                       | 11 ++--
 sound/soc/fsl/eukrea-tlv320.c                 |  2 +-
 sound/soc/fsl/fsl-asoc-card.c                 | 34 +++++------
 sound/soc/fsl/fsl_asrc.c                      |  2 +-
 sound/soc/fsl/fsl_aud2htx.c                   |  4 +-
 sound/soc/fsl/fsl_dma.c                       |  4 +-
 sound/soc/fsl/fsl_easrc.c                     |  4 +-
 sound/soc/fsl/fsl_esai.c                      |  2 +-
 sound/soc/fsl/fsl_micfil.c                    |  2 +-
 sound/soc/fsl/fsl_mqs.c                       |  2 +-
 sound/soc/fsl/fsl_rpmsg.c                     | 14 ++---
 sound/soc/fsl/fsl_spdif.c                     | 14 ++---
 sound/soc/fsl/fsl_ssi.c                       |  2 +-
 sound/soc/fsl/fsl_xcvr.c                      |  4 +-
 sound/soc/fsl/imx-audmux.c                    |  4 +-
 sound/soc/fsl/imx-card.c                      |  4 +-
 sound/soc/fsl/imx-es8328.c                    |  2 +-
 sound/soc/fsl/imx-hdmi.c                      |  4 +-
 sound/soc/fsl/imx-sgtl5000.c                  |  2 +-
 sound/soc/fsl/lpc3xxx-i2s.c                   |  2 +-
 sound/soc/fsl/mpc5200_psc_ac97.c              |  6 +-
 sound/soc/fsl/mpc5200_psc_i2s.c               |  6 +-
 sound/soc/fsl/pcm030-audio-fabric.c           |  4 +-
 sound/soc/generic/audio-graph-card.c          | 10 ++--
 .../generic/audio-graph-card2-custom-sample.c |  4 +-
 sound/soc/generic/audio-graph-card2.c         |  4 +-
 sound/soc/generic/simple-card.c               | 10 ++--
 sound/soc/generic/test-component.c            | 18 +++---
 sound/soc/google/chv3-i2s.c                   |  2 +-
 sound/soc/hisilicon/hi6210-i2s.c              |  1 -
 sound/soc/img/img-i2s-in.c                    |  2 +-
 sound/soc/img/img-i2s-out.c                   |  2 +-
 sound/soc/img/img-parallel-out.c              |  2 +-
 sound/soc/img/img-spdif-in.c                  |  2 +-
 sound/soc/img/img-spdif-out.c                 |  2 +-
 sound/soc/img/pistachio-internal-dac.c        |  2 +-
 sound/soc/intel/atom/sst/sst_acpi.c           |  9 ++-
 sound/soc/intel/catpt/device.c                |  4 +-
 sound/soc/intel/keembay/kmb_platform.c        |  8 +--
 sound/soc/kirkwood/armada-370-db.c            |  6 +-
 sound/soc/loongson/loongson_card.c            |  8 +--
 sound/soc/loongson/loongson_i2s_plat.c        |  2 +-
 sound/soc/mediatek/common/mtk-btcvsd.c        |  4 +-
 sound/soc/mediatek/mt2701/mt2701-afe-pcm.c    |  2 +-
 sound/soc/mediatek/mt2701/mt2701-cs42448.c    |  4 +-
 sound/soc/mediatek/mt2701/mt2701-hdmi.c       |  2 +-
 sound/soc/mediatek/mt2701/mt2701-wm8960.c     |  4 +-
 sound/soc/mediatek/mt6797/mt6797-afe-pcm.c    |  4 +-
 sound/soc/mediatek/mt6797/mt6797-mt6351.c     |  4 +-
 sound/soc/mediatek/mt7986/mt7986-wm8960.c     |  2 +-
 sound/soc/mediatek/mt8173/mt8173-afe-pcm.c    |  2 +-
 sound/soc/mediatek/mt8173/mt8173-max98090.c   |  2 +-
 .../mediatek/mt8173/mt8173-rt5650-rt5514.c    |  2 +-
 .../mediatek/mt8173/mt8173-rt5650-rt5676.c    |  2 +-
 sound/soc/mediatek/mt8173/mt8173-rt5650.c     |  2 +-
 sound/soc/mediatek/mt8183/mt8183-afe-pcm.c    |  4 +-
 .../mediatek/mt8183/mt8183-da7219-max98357.c  |  2 +-
 .../mt8183/mt8183-mt6358-ts3a227-max98357.c   |  2 +-
 sound/soc/mediatek/mt8186/mt8186-afe-pcm.c    |  4 +-
 sound/soc/mediatek/mt8188/mt8188-afe-pcm.c    |  4 +-
 sound/soc/mediatek/mt8188/mt8188-mt6359.c     | 10 ++--
 sound/soc/mediatek/mt8189/mt8189-afe-pcm.c    |  4 +-
 sound/soc/mediatek/mt8189/mt8189-nau8825.c    | 12 ++--
 sound/soc/mediatek/mt8192/mt8192-afe-pcm.c    |  4 +-
 .../mt8192/mt8192-mt6359-rt1015-rt5682.c      |  2 +-
 sound/soc/mediatek/mt8195/mt8195-afe-pcm.c    |  4 +-
 sound/soc/mediatek/mt8195/mt8195-mt6359.c     |  2 +-
 sound/soc/mediatek/mt8196/mt8196-afe-pcm.c    |  4 +-
 sound/soc/mediatek/mt8196/mt8196-nau8825.c    |  8 +--
 sound/soc/mediatek/mt8365/mt8365-afe-pcm.c    |  2 +-
 sound/soc/mediatek/mt8901/mt8901-afe-pcm.c    |  2 +-
 .../mediatek/mt8901/mt8901-sdw-legacy-mach.c  |  4 +-
 sound/soc/meson/aiu.c                         |  2 +-
 sound/soc/meson/axg-card.c                    |  3 +-
 sound/soc/meson/axg-frddr.c                   |  3 +-
 sound/soc/meson/axg-pdm.c                     |  3 +-
 sound/soc/meson/axg-spdifin.c                 |  3 +-
 sound/soc/meson/axg-spdifout.c                |  4 +-
 sound/soc/meson/axg-tdm-interface.c           |  4 +-
 sound/soc/meson/axg-tdmin.c                   |  3 +-
 sound/soc/meson/axg-tdmout.c                  |  3 +-
 sound/soc/meson/axg-toddr.c                   |  3 +-
 sound/soc/meson/g12a-toacodec.c               |  2 +-
 sound/soc/meson/g12a-tohdmitx.c               |  4 +-
 sound/soc/meson/gx-card.c                     |  3 +-
 sound/soc/meson/t9015.c                       |  6 +-
 sound/soc/mxs/mxs-saif.c                      |  2 +-
 sound/soc/mxs/mxs-sgtl5000.c                  |  2 +-
 sound/soc/pxa/mmp-sspa.c                      |  3 +-
 sound/soc/pxa/pxa-ssp.c                       |  2 +-
 sound/soc/pxa/pxa2xx-ac97.c                   |  6 +-
 sound/soc/qcom/apq8016_sbc.c                  |  6 +-
 sound/soc/qcom/apq8096.c                      |  5 +-
 sound/soc/qcom/lpass-apq8016.c                |  6 +-
 sound/soc/qcom/lpass-ipq806x.c                |  6 +-
 sound/soc/qcom/lpass-sc7180.c                 |  8 +--
 sound/soc/qcom/lpass-sc7280.c                 |  4 +-
 sound/soc/qcom/lpass-sm8650.c                 |  4 +-
 sound/soc/qcom/qaif-shikra.c                  |  2 +-
 sound/soc/qcom/qdsp6/q6adm.c                  |  2 +-
 sound/soc/qcom/qdsp6/q6afe-clocks.c           |  2 +-
 sound/soc/qcom/qdsp6/q6afe-dai.c              |  2 +-
 sound/soc/qcom/qdsp6/q6afe.c                  |  2 +-
 sound/soc/qcom/qdsp6/q6apm-dai.c              |  2 +-
 sound/soc/qcom/qdsp6/q6apm-lpass-dais.c       |  2 +-
 sound/soc/qcom/qdsp6/q6apm.c                  |  2 +-
 sound/soc/qcom/qdsp6/q6asm-dai.c              |  2 +-
 sound/soc/qcom/qdsp6/q6asm.c                  |  2 +-
 sound/soc/qcom/qdsp6/q6core.c                 |  2 +-
 sound/soc/qcom/qdsp6/q6prm-clocks.c           |  2 +-
 sound/soc/qcom/qdsp6/q6prm.c                  |  2 +-
 sound/soc/qcom/qdsp6/q6routing.c              |  2 +-
 sound/soc/qcom/qdsp6/q6usb.c                  |  2 +-
 sound/soc/qcom/sc7180.c                       |  8 +--
 sound/soc/qcom/sc7280.c                       |  2 +-
 sound/soc/qcom/sc8280xp.c                     |  3 +-
 sound/soc/qcom/sdm845.c                       |  2 +-
 sound/soc/qcom/sm8250.c                       |  3 +-
 sound/soc/qcom/storm.c                        |  2 +-
 sound/soc/qcom/x1e80100.c                     |  2 +-
 sound/soc/renesas/fsi.c                       |  6 +-
 sound/soc/renesas/rcar/core.c                 |  2 +-
 sound/soc/renesas/rcar/msiof.c                |  4 +-
 sound/soc/renesas/rz-ssi.c                    |  2 +-
 sound/soc/rockchip/rk3288_hdmi_analog.c       |  5 +-
 sound/soc/rockchip/rk3399_gru_sound.c         |  4 +-
 sound/soc/rockchip/rockchip_i2s.c             | 34 +++++------
 sound/soc/rockchip/rockchip_i2s_tdm.c         |  2 +-
 sound/soc/rockchip/rockchip_max98090.c        |  5 +-
 sound/soc/rockchip/rockchip_pdm.c             | 42 +++++++++-----
 sound/soc/rockchip/rockchip_rt5645.c          |  5 +-
 sound/soc/rockchip/rockchip_sai.c             |  4 +-
 sound/soc/rockchip/rockchip_spdif.c           | 56 ++++++++++++-------
 sound/soc/samsung/aries_wm8994.c              |  2 +-
 sound/soc/samsung/arndale.c                   |  6 +-
 sound/soc/samsung/i2s.c                       |  2 +-
 sound/soc/samsung/midas_wm1811.c              |  2 +-
 sound/soc/samsung/odroid.c                    | 10 ++--
 sound/soc/samsung/smdk_wm8994.c               |  2 +-
 sound/soc/samsung/snow.c                      |  8 +--
 sound/soc/samsung/tm2_wm5110.c                |  2 +-
 sound/soc/sdca/sdca_class_function.c          |  2 +-
 sound/soc/sof/imx/imx9.c                      |  3 +-
 sound/soc/sof/intel/bdw.c                     |  2 +-
 sound/soc/sof/intel/byt.c                     |  4 +-
 sound/soc/sof/mediatek/mt8186/mt8186.c        |  4 +-
 sound/soc/sof/mediatek/mt8195/mt8195.c        |  2 +-
 sound/soc/sof/sof-client-ipc-flood-test.c     |  2 +-
 .../soc/sof/sof-client-ipc-kernel-injector.c  |  2 +-
 sound/soc/sof/sof-client-ipc-msg-injector.c   |  2 +-
 sound/soc/sof/sof-client-probes.c             |  6 +-
 sound/soc/sophgo/cv1800b-sound-adc.c          |  1 -
 sound/soc/sophgo/cv1800b-tdm.c                |  1 -
 sound/soc/spacemit/k1_i2s.c                   |  4 +-
 sound/soc/sprd/sprd-mcdt.c                    |  2 +-
 sound/soc/sprd/sprd-pcm-dma.c                 |  4 +-
 sound/soc/starfive/jh7110_tdm.c               |  5 +-
 sound/soc/sti/sti_uniperif.c                  | 32 ++++++-----
 sound/soc/stm/stm32_adfsdm.c                  |  4 +-
 sound/soc/stm/stm32_i2s.c                     |  3 +-
 sound/soc/stm/stm32_sai.c                     |  3 +-
 sound/soc/stm/stm32_sai_sub.c                 | 13 +++--
 sound/soc/stm/stm32_spdifrx.c                 |  7 +--
 sound/soc/sunxi/sun4i-codec.c                 |  2 +-
 sound/soc/sunxi/sun4i-i2s.c                   |  2 +-
 sound/soc/sunxi/sun50i-codec-analog.c         |  2 +-
 sound/soc/sunxi/sun8i-codec-analog.c          |  2 +-
 sound/soc/sunxi/sun8i-codec.c                 |  2 +-
 sound/soc/tegra/tegra186_asrc.c               |  2 +-
 sound/soc/tegra/tegra186_dspk.c               |  2 +-
 sound/soc/tegra/tegra20_ac97.c                |  4 +-
 sound/soc/tegra/tegra20_das.c                 |  4 +-
 sound/soc/tegra/tegra20_i2s.c                 |  4 +-
 sound/soc/tegra/tegra20_spdif.c               |  4 +-
 sound/soc/tegra/tegra210_admaif.c             |  2 +-
 sound/soc/tegra/tegra210_adx.c                |  2 +-
 sound/soc/tegra/tegra210_ahub.c               |  2 +-
 sound/soc/tegra/tegra210_amx.c                |  2 +-
 sound/soc/tegra/tegra210_dmic.c               |  2 +-
 sound/soc/tegra/tegra210_i2s.c                |  2 +-
 sound/soc/tegra/tegra210_mixer.c              |  2 +-
 sound/soc/tegra/tegra210_mvc.c                |  2 +-
 sound/soc/tegra/tegra210_ope.c                |  2 +-
 sound/soc/tegra/tegra210_sfc.c                |  2 +-
 sound/soc/tegra/tegra30_ahub.c                |  2 +-
 sound/soc/tegra/tegra30_i2s.c                 |  2 +-
 sound/soc/tegra/tegra_asoc_machine.c          |  2 +-
 sound/soc/tegra/tegra_audio_graph_card.c      | 26 ++++++---
 sound/soc/ti/davinci-i2s.c                    |  6 +-
 sound/soc/ti/j721e-evm.c                      |  2 +-
 sound/soc/ti/omap-abe-twl6040.c               |  4 +-
 sound/soc/ti/omap-dmic.c                      |  2 +-
 sound/soc/ti/omap-mcbsp.c                     |  2 +-
 sound/soc/ti/omap-mcpdm.c                     |  2 +-
 sound/soc/ti/omap-twl4030.c                   |  4 +-
 sound/soc/ti/rx51.c                           |  4 +-
 sound/soc/uniphier/aio-ld11.c                 |  6 +-
 sound/soc/uniphier/aio-pxs2.c                 |  6 +-
 sound/soc/uniphier/evea.c                     |  8 +--
 sound/soc/ux500/ux500_msp_dai.c               |  4 +-
 sound/soc/xilinx/xlnx_formatter_pcm.c         |  4 +-
 sound/soc/xilinx/xlnx_i2s.c                   |  6 +-
 sound/soc/xilinx/xlnx_spdif.c                 |  4 +-
 sound/soc/xtensa/xtfpga-i2s.c                 |  4 +-
 477 files changed, 1191 insertions(+), 1199 deletions(-)


base-commit: 1c7085b7b1c1af7a491a7c8275f02acb853e4045
-- 
2.56.0.rc1


